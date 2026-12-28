import 'dart:convert';
import 'dart:io';

import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/auth/data/clerk_auth_repository.dart';
import 'package:al_riwaq/features/auth/domain/auth_step.dart';
import 'package:clerk_auth/clerk_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import '../../../helpers/mock_data.dart';

const _at = 1766000000000;

/// A small Clerk: one account, whose code is 424242.
class _Clerk implements HttpService {
  bool offline = false;
  bool signedIn = false;
  bool revoked = false;
  bool codeSent = false;
  bool signingIn = false;
  String? organization = 'org_1';
  final calls = <String>[];

  /// Calls to [path], ignoring the ones before.
  int count(String path) => calls.where((c) => c.endsWith(path)).length;

  Map<String, Object?> _organization(String id) => {
    'id': id,
    'name': id,
    'updated_at': _at,
    'created_at': _at,
  };

  Map<String, Object?> get _publicUser => {'identifier': 'a@example.com'};

  Map<String, Object?> get _client => {
    'id': 'client_1',
    'updated_at': _at,
    'created_at': _at,
    'last_active_session_id': signedIn ? 'sess_1' : null,
    'sign_in': signingIn
        ? {
            'id': 'sia_1',
            'status': 'needs_first_factor',
            'identifier': 'a@example.com',
            'supported_first_factors': [
              {'strategy': 'email_code'},
            ],
            'first_factor_verification': codeSent
                ? {
                    'status': 'unverified',
                    'strategy': 'email_code',
                    'attempts': 0,
                    'expire_at': _at,
                  }
                : null,
          }
        : null,
    'sessions': [
      if (signedIn)
        {
          'id': 'sess_1',
          'status': organization == null ? 'pending' : 'active',
          'last_active_at': _at,
          'expire_at': _at,
          'abandon_at': _at,
          'last_active_organization_id': organization,
          'public_user_data': _publicUser,
          'user': {
            'id': 'user_1',
            'create_organization_enabled': true,
            'last_sign_in_at': _at,
            'updated_at': _at,
            'created_at': _at,
            'last_active_at': _at,
            'organization_memberships': [
              for (final id in ['org_1', 'org_2'])
                {
                  'id': 'mem_$id',
                  'role': 'org:admin',
                  'role_name': 'Admin',
                  'updated_at': _at,
                  'created_at': _at,
                  'organization': _organization(id),
                  'permissions': <String>[],
                },
            ],
          },
        },
    ],
  };

  String get _jwt {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    String part(Object json) =>
        base64Url.encode(utf8.encode(jsonEncode(json))).replaceAll('=', '');
    final body = {
      'exp': now + 60,
      'nbf': now - 10,
      if (organization != null) 'o': {'id': organization},
    };
    return '${part({'alg': 'RS256'})}.${part(body)}.signature';
  }

  http.Response _json(Object body, [int status = 200]) => http.Response(
    jsonEncode(body),
    status,
    headers: {'authorization': 'client-token'},
  );

  http.Response _error(int status, String code) => _json({
    'errors': [
      {'code': code, 'message': code},
    ],
  }, status);

  http.Response get _ok => _json({'response': null, 'client': _client});

  @override
  Future<http.Response> send(
    HttpMethod method,
    Uri uri, {
    Map<String, String>? headers,
    Map<String, dynamic>? params,
    String? body,
  }) async {
    final path = uri.path.replaceFirst('/v1', '');
    calls.add('$method $path');
    if (offline) throw const SocketException('offline');
    if (revoked) signedIn = false;
    switch (path) {
      case '/environment':
        return _json({
          'auth_config': {'id': 'a', 'single_session_mode': true},
          'display_config': {
            'id': 'd',
            'instance_environment_type': 'development',
          },
          'user_settings': {
            'password_settings': {'min_length': 15},
            'attributes': {
              'phone_number': {'enabled': true, 'required': true},
              'password': {'enabled': false, 'required': false},
            },
          },
          'organization_settings': {'enabled': true},
        });
      case '/client':
        return _json({'response': _client});
      case '/client/sign_ins':
        if (params?['identifier'] != 'a@example.com') {
          return _error(422, 'form_identifier_not_found');
        }
        signingIn = true;
        codeSent = false;
        return _ok;
      case '/client/sign_ins/sia_1/prepare_first_factor':
        codeSent = true;
        return _ok;
      case '/client/sign_ins/sia_1/attempt_first_factor':
        if (params?['code'] != '424242') {
          return _error(422, 'form_code_incorrect');
        }
        signingIn = false;
        signedIn = true;
        return _ok;
      case '/client/sessions/sess_1/tokens':
        if (!signedIn) return _error(404, 'resource_not_found');
        return _json({'jwt': _jwt});
      case '/client/sessions/sess_1/touch':
        organization = params?['active_organization_id'] as String?;
        return _ok;
      case '/client/sessions/sess_1/remove':
        signedIn = false;
        return _ok;
    }
    return _error(404, 'unknown_path');
  }

  @override
  Future<void> initialize() async {}

  @override
  void terminate() {}

  @override
  Future<bool> ping(Uri uri, {required Duration timeout}) async => !offline;

  @override
  Future<http.Response> sendByteStream(
    HttpMethod method,
    Uri uri,
    http.ByteStream byteStream,
    int length,
    Map<String, String> headers,
  ) => throw UnimplementedError();
}

class _Memory implements Persistor {
  final values = <String, String>{};

  @override
  Future<void> initialize() async {}

  @override
  void terminate() {}

  @override
  T? read<T>(String key) => switch (values[key]) {
    final value? => jsonDecode(value) as T?,
    null => null,
  };

  @override
  void write<T>(String key, T value) => values[key] = jsonEncode(value);

  @override
  void delete(String key) => values.remove(key);
}

void main() {
  late _Clerk clerk;
  late _Memory memory;

  setUp(() {
    clerk = _Clerk();
    memory = _Memory();
  });

  Future<ClerkAuthRepository> start() => ClerkAuthRepository.start(
    'pk_test_${base64.encode(utf8.encode(r'clerk.test$'))}',
    persistor: memory,
    httpService: clerk,
  );

  Future<ClerkAuthRepository> signedIn() async {
    final auth = await start();
    ok(await auth.signIn('a@example.com'));
    expect(ok(await auth.submitCode('424242')), isA<AuthSignedIn>());
    return auth;
  }

  test('signs in with a code', () async {
    final auth = await start();
    expect(auth.isSignedIn, isFalse);
    expect(
      ok(await auth.signIn('a@example.com')),
      isA<AuthCodeNeeded>()
          .having((c) => c.channel, 'channel', CodeChannel.email)
          .having((c) => c.sentTo, 'sentTo', 'a@example.com'),
    );
    expect(
      err(await auth.submitCode('111111')),
      isServerFailure('form_code_incorrect'),
    );
    expect(ok(await auth.submitCode('424242')), isA<AuthSignedIn>());
    expect((auth.userId, auth.activeMarkazId), ('user_1', 'org_1'));
  });

  test('asking again for the same address sends a new code', () async {
    final auth = await start();
    ok(await auth.signIn('a@example.com'));
    ok(await auth.signIn('a@example.com'));
    expect(clerk.count('/prepare_first_factor'), 2);
  });

  test("failures carry Clerk's code; offline is a NetworkFailure", () async {
    final auth = await start();
    expect(
      err(await auth.signIn('b@example.com')),
      isServerFailure('form_identifier_not_found'),
    );
    clerk.offline = true;
    expect(err(await auth.signIn('a@example.com')), isA<NetworkFailure>());
  });

  test('says which fields the sign-up form needs', () async {
    final auth = await start();
    expect(ok(await auth.signUpFields()), (
      phone: true,
      password: false,
      passwordLength: 15,
    ));
  });

  test('requests at once share a token, which is then cached', () async {
    final auth = await signedIn();
    final tokens = await Future.wait([auth.token(), auth.token()]);
    expect(tokens.toSet(), hasLength(1));
    expect(await auth.token(), tokens.first);
    expect(clerk.count('/tokens'), 1);
  });

  test('stays signed in after a restart without a connection', () async {
    await signedIn();
    clerk.offline = true;
    final auth = await start();
    expect(auth.isSignedIn, isTrue);
    expect(auth.activeMarkazId, 'org_1');
    await expectLater(auth.token(), throwsA(isA<NetworkFailure>()));
    expect(auth.isSignedIn, isTrue);
  });

  test('a revoked session ends', () async {
    final auth = await signedIn();
    final ended = expectLater(auth.sessionEnded, emits(null));
    clerk.revoked = true;
    await expectLater(auth.token(), throwsA(isA<UnauthorizedFailure>()));
    expect(auth.isSignedIn, isFalse);
    await ended;
  });

  test('switches Markaz, with a token for the new one', () async {
    final auth = await signedIn();
    final before = await auth.token();
    ok(await auth.switchMarkaz('org_2'));
    expect(auth.activeMarkazId, 'org_2');
    expect(await auth.token(), isNot(before));
    expect(err(await auth.switchMarkaz('org_x')), isA<NotFoundFailure>());
    expect(auth.activeMarkazId, 'org_2');
  });

  test(
    'signing out ends the session at Clerk too, or offline just here',
    () async {
      var auth = await signedIn();
      await auth.signOut();
      expect(auth.isSignedIn, isFalse);
      expect(clerk.signedIn, isFalse);

      auth = await signedIn();
      clerk.offline = true;
      await auth.signOut();
      expect(auth.isSignedIn, isFalse);
      expect((await start()).isSignedIn, isFalse);
    },
  );
}
