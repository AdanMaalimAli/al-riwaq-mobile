import 'package:al_riwaq/core/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig.parse', () {
    test('accepts matching env and flavor', () {
      final config = AppConfig.parse(
        env: 'staging',
        apiBaseUrl: 'https://staging.test/api/v1',
        useMockData: false,
        flavor: 'staging',
      );
      expect(config.env, AppEnv.staging);
      expect(config.isProd, isFalse);
    });

    test('rejects a missing env file', () {
      expect(
        () => AppConfig.parse(env: '', apiBaseUrl: '', useMockData: false),
        throwsStateError,
      );
    });

    test('rejects an env file that does not match the flavor', () {
      expect(
        () => AppConfig.parse(
          env: 'prod',
          apiBaseUrl: 'https://api.test/api/v1',
          useMockData: false,
          flavor: 'dev',
        ),
        throwsStateError,
      );
    });
  });
}
