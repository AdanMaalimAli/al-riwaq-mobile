import 'dart:io';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/failure.dart';
import 'package:dio/dio.dart';

typedef Json = Map<String, dynamic>;

/// Calls the Al-Riwaq API with the session token of `AuthRepository`. Every
/// problem comes out as a [Failure]; `guard` in the repositories turns that
/// into a `Result`.
class ApiClient {
  new({
    required String baseUrl,
    required this.token,
    this.onReached,
    HttpClientAdapter? adapter,
  }) : _dio = Dio(
         BaseOptions(
           baseUrl: baseUrl,
           connectTimeout: const Duration(seconds: 10),
           sendTimeout: const Duration(seconds: 20),
           receiveTimeout: const Duration(seconds: 20),
           listFormat: ListFormat.multi,
           // Statuses are handled in [_send].
           validateStatus: (_) => true,
         ),
       ) {
    if (adapter != null) _dio.httpClientAdapter = adapter;
  }

  /// Gives a valid bearer token, or throws a [Failure].
  final Future<String> Function() token;

  /// Told after every call whether the server answered.
  final void Function({required bool reached})? onReached;
  final Dio _dio;

  /// Null values in [query] are left out; a list repeats the parameter.
  Future<Json> get(String path, {Map<String, Object?> query = const {}}) =>
      _send('GET', path, query: query);

  Future<Json> post(String path, {Object? body, String? idempotencyKey}) =>
      _send('POST', path, body: body, idempotencyKey: idempotencyKey);

  Future<Json> put(String path, {Object? body}) =>
      _send('PUT', path, body: body);

  Future<Json> patch(String path, {Object? body}) =>
      _send('PATCH', path, body: body);

  Future<Json> delete(String path) => _send('DELETE', path);

  void close() => _dio.close(force: true);

  Future<Json> _send(
    String method,
    String path, {
    Map<String, Object?> query = const {},
    Object? body,
    String? idempotencyKey,
  }) async {
    final Response<Object?> response;
    try {
      final bearer = await token();
      response = await _dio.request<Object?>(
        path,
        data: body,
        queryParameters: {
          for (final MapEntry(:key, :value) in query.entries) key: ?value,
        },
        options: Options(
          method: method,
          headers: {
            'Authorization': 'Bearer $bearer',
            'Idempotency-Key': ?idempotencyKey,
          },
        ),
      );
    } on NetworkFailure {
      // The token couldn't be renewed.
      onReached?.call(reached: false);
      rethrow;
    } on DioException catch (e) {
      if (!_isNetwork(e)) rethrow;
      onReached?.call(reached: false);
      throw const NetworkFailure();
    }
    onReached?.call(reached: true);
    final status = response.statusCode ?? 0;
    final data = response.data;
    if (status < 200 || status >= 300) throw apiFailure(status, data);
    if (status == 204) return const {};
    if (data is Json) return data;
    throw FormatException('$method answered $status without a JSON object');
  }

  static bool _isNetwork(DioException e) => switch (e.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.connectionError ||
    DioExceptionType.badCertificate => true,
    _ => e.error is IOException,
  };
}

/// The [Failure] for an error answer, `{ error: { code, message } }`.
Failure apiFailure(int status, Object? body) {
  final error = body is Json ? body['error'] : null;
  final code = error is Json ? error['code'] : null;
  final message = error is Json ? error['message'] : null;
  return switch (status) {
    401 => const UnauthorizedFailure(),
    403 => switch (code) {
      'MARKAZ_PENDING' => const RestrictedFailure(
        MarkazRestriction.markazPending,
      ),
      'MARKAZ_SUSPENDED' => const RestrictedFailure(
        MarkazRestriction.markazSuspended,
      ),
      'SUBSCRIPTION_PAST_DUE' => const RestrictedFailure(
        MarkazRestriction.subscriptionPastDue,
      ),
      _ => const ForbiddenFailure(),
    },
    404 => const NotFoundFailure(),
    // Busy or restarting: the same as not reaching it, so try again later.
    429 || 502 || 503 || 504 => const NetworkFailure(),
    _ => ServerFailure(
      code: code is String ? code : 'HTTP_$status',
      message: message is String ? message : null,
      statusCode: status,
    ),
  };
}
