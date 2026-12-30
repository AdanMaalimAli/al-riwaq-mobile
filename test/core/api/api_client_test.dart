import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/features/courses/data/api_courses_repository.dart';
import 'package:al_riwaq/features/courses/data/courses_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

class _Server implements HttpClientAdapter {
  int status = 200;
  String body = '{"ok":true}';
  Exception? error;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    if (error case final error?) throw error;
    return ResponseBody.fromString(
      body,
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _Server server;
  late ApiClient api;

  setUp(() {
    server = _Server();
    api = ApiClient(
      baseUrl: 'https://api.test/api/v1',
      token: () async => 'jwt',
      adapter: server,
    );
  });

  test('reports whether the server answered', () async {
    final answers = <bool>[];
    final reporting = ApiClient(
      baseUrl: 'https://api.test/api/v1',
      token: () async => 'jwt',
      onReached: ({required reached}) => answers.add(reached),
      adapter: server,
    );
    await reporting.get('/me');
    server.error = const SocketException('no network');
    await expectLater(reporting.get('/me'), throwsA(isA<NetworkFailure>()));
    expect(answers, [true, false]);
  });

  test('a course field that was emptied is sent as null', () async {
    await ApiCoursesRepository(api).updateCourse(
      'c1',
      CourseUpdate(title: 'Fiqh'),
      clear: {CourseField.level},
    );
    final request = server.requests.single;
    expect((request.method, request.path), ('PATCH', '/courses/c1'));
    expect(request.data, {'title': 'Fiqh', 'level': null});
  });

  test('sends the token, repeats lists and leaves nulls out', () async {
    final json = await api.get(
      '/sessions',
      query: {
        'status': ['LIVE', 'DONE'],
        'cursor': null,
        'limit': 20,
      },
    );
    expect(json, {'ok': true});
    final request = server.requests.single;
    expect(
      '${request.uri}',
      'https://api.test/api/v1/sessions?status=LIVE&status=DONE&limit=20',
    );
    expect(request.headers['Authorization'], 'Bearer jwt');
    expect(request.headers.containsKey('Idempotency-Key'), isFalse);
  });

  test('sends the body and the idempotency key', () async {
    await api.post('/markaz', body: {'name': 'A'}, idempotencyKey: 'key');
    final request = server.requests.single;
    expect(request.data, {'name': 'A'});
    expect(request.headers['Idempotency-Key'], 'key');
  });

  test('an answer without content is empty', () async {
    server
      ..status = 204
      ..body = '';
    expect(await api.delete('/x'), isEmpty);
  });

  Future<Object?> failureOf(int status, [String? code]) async {
    server
      ..status = status
      ..body = jsonEncode({
        'error': {'code': code, 'message': 'm'},
      });
    try {
      await api.get('/x');
      return null;
    } on Object catch (e) {
      return e;
    }
  }

  test('turns error answers into failures', () async {
    expect(await failureOf(401), isA<UnauthorizedFailure>());
    expect(await failureOf(403, 'FORBIDDEN'), isA<ForbiddenFailure>());
    expect(await failureOf(404), isA<NotFoundFailure>());
    expect(await failureOf(503), isA<NetworkFailure>());
    expect(await failureOf(429), isA<NetworkFailure>());
    expect(
      await failureOf(409, 'CONFLICT'),
      isA<ServerFailure>()
          .having((f) => f.code, 'code', 'CONFLICT')
          .having((f) => f.statusCode, 'status', 409),
    );
  });

  test('a restricted Markaz is not the same as a missing permission', () async {
    for (final (code, restriction) in [
      ('MARKAZ_PENDING', MarkazRestriction.markazPending),
      ('MARKAZ_SUSPENDED', MarkazRestriction.markazSuspended),
      ('SUBSCRIPTION_PAST_DUE', MarkazRestriction.subscriptionPastDue),
    ]) {
      final failure = await failureOf(403, code);
      expect(
        failure,
        isA<RestrictedFailure>().having(
          (f) => f.restriction,
          'restriction',
          restriction,
        ),
      );
      expect((failure! as Failure).keepsQueued, isTrue);
    }
    expect(((await failureOf(403))! as Failure).keepsQueued, isFalse);
  });

  test('an error page that is not JSON still gives a failure', () async {
    server
      ..status = 500
      ..body = '"oops"';
    await expectLater(
      api.get('/x'),
      throwsA(isA<ServerFailure>().having((f) => f.code, 'code', 'HTTP_500')),
    );
  });

  test('no connection is a NetworkFailure', () async {
    server.error = const SocketException('offline');
    await expectLater(api.get('/x'), throwsA(isA<NetworkFailure>()));
  });

  test('without a token nothing is sent', () async {
    final signedOut = ApiClient(
      baseUrl: 'https://api.test',
      token: () => throw const UnauthorizedFailure(),
      adapter: server,
    );
    await expectLater(
      signedOut.get('/me'),
      throwsA(isA<UnauthorizedFailure>()),
    );
    expect(server.requests, isEmpty);
  });
}
