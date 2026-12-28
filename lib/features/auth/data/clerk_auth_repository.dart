import 'dart:async';
import 'dart:io';

import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/observability/error_reporting.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/auth/data/secure_persistor.dart';
import 'package:al_riwaq/features/auth/domain/auth_step.dart';
import 'package:clerk_auth/clerk_auth.dart';
import 'package:http/http.dart' as http;

/// Signs in with Clerk through `clerk_auth`, the SDK under `clerk_flutter`
/// (whose ready-made screens we don't use). It is a beta: no other file may
/// import it, so it can be replaced here alone.
///
/// Failures are [ServerFailure]s with Clerk's own error code.
class ClerkAuthRepository implements AuthRepository {
  new(this._auth);

  /// Restores the saved session. Waits for Clerk for 2 seconds at most, so
  /// the app also opens offline.
  static Future<ClerkAuthRepository> start(
    String publishableKey, {
    Persistor? persistor,
    HttpService httpService = const _ClerkHttp(),
  }) async {
    final auth = Auth(
      config: AuthConfig(
        publishableKey: publishableKey,
        persistor: persistor ?? SecurePersistor(),
        httpService: httpService,
        // Tokens are fetched when a request needs one.
        sessionTokenPolling: false,
        clientRefreshPeriod: Duration.zero,
        telemetryPeriod: Duration.zero,
        // Our own screens and Riverpod retry.
        retryOptions: const RetryOptions(maxAttempts: 1),
      ),
    );
    try {
      await auth.initialize();
    } on Object catch (error, stackTrace) {
      await reportError(error, stackTrace);
    }
    return ClerkAuthRepository(auth);
  }

  final Auth _auth;
  final _sessionEnded = StreamController<void>.broadcast();

  /// The code being waited for.
  Strategy _strategy = Strategy.emailCode;
  bool _signingUp = false;
  Future<String>? _tokenRequest;

  @override
  bool get isSignedIn => _auth.isSignedIn;

  @override
  String? get userId => _auth.user?.id;

  @override
  String? get activeMarkazId => _auth.organization?.id;

  @override
  Stream<void> get sessionEnded => _sessionEnded.stream;

  // ── Tokens ─────────────────────────────────────────────────────────

  /// Tokens live a minute and are cached; requests at the same time share one
  /// call to Clerk.
  @override
  Future<String> token() =>
      _tokenRequest ??= _fetchToken().whenComplete(() => _tokenRequest = null);

  Future<String> _fetchToken() async {
    if (!isSignedIn) throw const UnauthorizedFailure();
    try {
      final token = await _auth.sessionToken(
        // Without an organization the SDK starts a polling timer.
        organization: _auth.organization ?? Organization.personal,
      );
      return token.jwt;
    } on Object catch (error) {
      if (error case ClerkError(code: ClerkErrorCode.serverErrorResponse)
          when await _isSessionOver()) {
        _auth.client = Client.empty;
        _sessionEnded.add(null);
        throw const UnauthorizedFailure();
      }
      throw _failureOf(error);
    }
  }

  /// Clerk refused a token without the SDK saying why: ask whether the
  /// session still exists.
  Future<bool> _isSessionOver() async {
    final before = _auth.client;
    await _auth.refreshClient();
    final now = _auth.client;
    if (now.isEmpty) {
      // How the SDK reports any error here; it says nothing about the session.
      _auth.client = before;
      throw const NetworkFailure();
    }
    return now.activeSession == null;
  }

  // ── Signing in and up ──────────────────────────────────────────────

  @override
  Future<Result<AuthStep>> signIn(String identifier) => _run(() async {
    await _startOver();
    _signingUp = false;
    _strategy = identifier.contains('@')
        ? Strategy.emailCode
        : Strategy.phoneCode;
    await _auth.attemptSignIn(strategy: _strategy, identifier: identifier);
    return await _next();
  });

  @override
  Future<Result<SignUpFields>> signUpFields() => _run(() async {
    await _needEnvironment();
    final attributes = _auth.env.user.attributes;
    bool required(UserAttribute a) => attributes[a]?.isRequired ?? false;
    final length = _auth.env.user.passwordSettings.minLength;
    return (
      phone: required(UserAttribute.phoneNumber),
      password: required(UserAttribute.password),
      // 8 is Clerk's own minimum.
      passwordLength: length > 0 ? length : 8,
    );
  });

  @override
  Future<Result<AuthStep>> signUp(NewAccount account) => _run(() async {
    await _startOver();
    _signingUp = true;
    _strategy = Strategy.emailCode;
    await _auth.attemptSignUp(
      strategy: _strategy,
      firstName: account.firstName,
      lastName: account.lastName,
      emailAddress: account.email,
      phoneNumber: account.phone,
      password: account.password,
      passwordConfirmation: account.password,
    );
    return await _next();
  });

  @override
  Future<Result<AuthStep>> submitCode(String code) => _run(() async {
    if (_signingUp) {
      await _auth.attemptSignUp(strategy: _strategy, code: code);
    } else {
      await _auth.attemptSignIn(strategy: _strategy, code: code);
    }
    return await _next();
  });

  @override
  Future<Result<void>> resendCode() => _run(() async {
    await _auth.resendCode(_strategy);
  });

  /// What is missing now; sends the next code when there is another.
  Future<AuthStep> _next() async {
    if (_auth.isSignedIn) return const AuthSignedIn();
    return _signingUp ? await _nextInSignUp() : await _nextInSignIn();
  }

  Future<AuthStep> _nextInSignUp() async {
    final signUp = _auth.signUp;
    if (signUp == null || signUp.missingFields.isNotEmpty) {
      throw const ServerFailure(code: 'sign_up_incomplete');
    }
    final byPhone = !signUp.unverified(Field.emailAddress);
    if (byPhone && !signUp.unverified(Field.phoneNumber)) {
      throw const ServerFailure(code: 'sign_up_incomplete');
    }
    _strategy = byPhone ? Strategy.phoneCode : Strategy.emailCode;
    if (!signUp.isVerifying(_strategy)) {
      await _auth.attemptSignUp(strategy: _strategy);
    }
    return AuthCodeNeeded(
      byPhone ? CodeChannel.phone : CodeChannel.email,
      sentTo: byPhone ? signUp.phoneNumber : signUp.emailAddress,
    );
  }

  Future<AuthStep> _nextInSignIn() async {
    final signIn = _auth.signIn;
    if (signIn == null || !signIn.needsFactor) {
      throw const ServerFailure(code: 'sign_in_incomplete');
    }
    if (signIn.needsFirstFactor) {
      return AuthCodeNeeded(
        _strategy == Strategy.phoneCode ? CodeChannel.phone : CodeChannel.email,
        sentTo: signIn.identifier,
      );
    }
    // A second factor, for accounts that turned it on.
    const usable = {
      Strategy.totp: CodeChannel.authenticatorApp,
      Strategy.phoneCode: CodeChannel.phone,
      Strategy.emailCode: CodeChannel.email,
    };
    for (final MapEntry(key: strategy, value: channel) in usable.entries) {
      final factor = signIn.supportedSecondFactors
          .where((f) => f.strategy == strategy)
          .firstOrNull;
      if (factor == null) continue;
      _strategy = strategy;
      // Sends the code; for an authenticator app there is nothing to send.
      await _auth.attemptSignIn(strategy: strategy);
      return AuthCodeNeeded(channel, sentTo: factor.safeIdentifier);
    }
    throw const ServerFailure(code: 'second_factor_unsupported');
  }

  /// Forgets an unfinished attempt: the SDK would continue it, and not send a
  /// new code to the same address.
  Future<void> _startOver() async {
    await _needEnvironment();
    final Client(:id, :sessions, :lastActiveSessionId, :updatedAt, :createdAt) =
        _auth.client;
    _auth.client = Client(
      id: id,
      sessions: sessions,
      lastActiveSessionId: lastActiveSessionId,
      updatedAt: updatedAt,
      createdAt: createdAt,
    );
  }

  /// Missing when the app was first opened offline.
  Future<void> _needEnvironment() async {
    if (_auth.env.isNotEmpty) return;
    await _auth.refreshEnvironment();
    if (_auth.env.isEmpty) throw const NetworkFailure();
  }

  // ── Markaz and signing out ─────────────────────────────────────────

  @override
  Future<Result<void>> switchMarkaz(String markazId) => _run(() async {
    // A Markaz made a moment ago isn't in the saved session yet.
    final organization = _organization(markazId) ?? await _refreshed(markazId);
    if (organization == null) throw const NotFoundFailure();
    await _auth.setActiveOrganization(organization);
    if (activeMarkazId != markazId) throw const NotFoundFailure();
  });

  Organization? _organization(String id) => _auth.user?.organizationMemberships
      ?.map((m) => m.organization)
      .where((o) => o.id == id)
      .firstOrNull;

  Future<Organization?> _refreshed(String id) async {
    final before = _auth.client;
    await _auth.refreshClient();
    if (_auth.client.isEmpty) {
      // How the SDK reports any error here; it isn't a sign-out.
      _auth.client = before;
      throw const NetworkFailure();
    }
    return _organization(id);
  }

  /// Also works offline: then the session ends on this device only.
  @override
  Future<void> signOut() async {
    try {
      // The SDK's own signOut drops the credentials before its request, so
      // that alone would leave the session open at Clerk.
      if (_auth.session case final session?) {
        await _auth.signOutOf(session);
      }
    } on Object {
      // Offline, or already over.
    }
    await _auth.signOut();
  }

  // ── Errors ─────────────────────────────────────────────────────────

  Future<Result<T>> _run<T>(Future<T> Function() body) => guard(() async {
    try {
      return await body();
    } on Object catch (error, stackTrace) {
      Error.throwWithStackTrace(_failureOf(error), stackTrace);
    }
  });

  static Exception _failureOf(Object error) => switch (error) {
    Failure() => error,
    IOException() ||
    TimeoutException() ||
    http.ClientException() ||
    // Not from Clerk, such as a Wi-Fi sign-in page.
    FormatException() => const NetworkFailure(),
    ClerkError(code: ClerkErrorCode.noSessionTokenRetrieved) =>
      const UnauthorizedFailure(),
    ClerkError(code: ClerkErrorCode.tooManyRetries) => _tooMany,
    ClerkError(:final errors?) => _fromCode(errors.error.code ?? 'unknown'),
    ClerkError(:final code) => ServerFailure(code: code.name),
    _ => UnexpectedFailure(error),
  };

  static const _tooMany = ServerFailure(
    code: 'too_many_requests',
    statusCode: 429,
  );

  static Failure _fromCode(String code) => switch (code) {
    'socket_exception' => const NetworkFailure(),
    'too_many_retries' => _tooMany,
    _ => ServerFailure(code: code),
  };
}

/// The SDK sets no time limit on its requests.
class _ClerkHttp extends DefaultHttpService {
  const new();

  @override
  Future<http.Response> send(
    HttpMethod method,
    Uri uri, {
    Map<String, String>? headers,
    Map<String, dynamic>? params,
    String? body,
  }) => super
      .send(method, uri, headers: headers, params: params, body: body)
      .timeout(
        const Duration(seconds: 15),
        onTimeout: () => throw const SocketException('Clerk timed out'),
      );
}
