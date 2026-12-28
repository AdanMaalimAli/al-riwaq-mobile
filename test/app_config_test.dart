import 'package:al_riwaq/core/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig.parse', () {
    test('accepts matching env and flavor', () {
      final config = AppConfig.parse(
        env: 'staging',
        apiBaseUrl: 'https://staging.test/api/v1',
        useMockData: false,
        clerkPublishableKey: 'pk_test_x',
        sentryDsn: '',
        flavor: 'staging',
      );
      expect(config.env, AppEnv.staging);
      expect(config.isProd, isFalse);
    });

    test('needs a Clerk key when it uses the API', () {
      AppConfig parse({required bool mock}) => AppConfig.parse(
        env: 'dev',
        apiBaseUrl: 'http://localhost/api/v1',
        useMockData: mock,
        sentryDsn: '',
      );
      expect(() => parse(mock: false), throwsStateError);
      expect(parse(mock: true).useMockData, isTrue);
    });

    test('rejects a missing env file', () {
      expect(
        () => AppConfig.parse(
          env: '',
          apiBaseUrl: '',
          useMockData: false,
          sentryDsn: '',
        ),
        throwsStateError,
      );
    });

    test('rejects an env file that does not match the flavor', () {
      expect(
        () => AppConfig.parse(
          env: 'prod',
          apiBaseUrl: 'https://api.test/api/v1',
          useMockData: false,
          sentryDsn: '',
          flavor: 'dev',
        ),
        throwsStateError,
      );
    });
  });

  group('sentryEnabled', () {
    AppConfig config(AppEnv env, String dsn) => AppConfig(
      env: env,
      apiBaseUrl: 'https://api.test',
      useMockData: false,
      sentryDsn: dsn,
    );
    const dsn = 'https://key@o0.ingest.sentry.io/0';

    test('is off in dev even with a DSN', () {
      expect(config(AppEnv.dev, dsn).sentryEnabled, isFalse);
    });

    test('is off without a DSN', () {
      expect(config(AppEnv.prod, '').sentryEnabled, isFalse);
    });

    test('is on in staging and prod with a DSN', () {
      expect(config(AppEnv.staging, dsn).sentryEnabled, isTrue);
      expect(config(AppEnv.prod, dsn).sentryEnabled, isTrue);
    });
  });
}
