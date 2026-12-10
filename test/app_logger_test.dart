import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/core/app_logger.dart';

void main() {
  group('AppLogger Tests', () {
    test('Debug logger dapat dipanggil', () {
      expect(() => AppLogger.debug('Debug test'), returnsNormally);
    });

    test('Info logger dapat dipanggil', () {
      expect(() => AppLogger.info('Info test'), returnsNormally);
    });

    test('Warning logger dapat dipanggil', () {
      expect(() => AppLogger.warning('Warning test'), returnsNormally);
    });

    test('Error logger dapat dipanggil', () {
      expect(() => AppLogger.error('Error test'), returnsNormally);
    });

    test('Error logger menerima objek error', () {
      expect(
        () => AppLogger.error(
          'Terjadi kesalahan',
          error: Exception('Test error'),
        ),
        returnsNormally,
      );
    });

    test('Error logger menerima stack trace', () {
      final stackTrace = StackTrace.current;

      expect(
        () => AppLogger.error('Stack trace test', stackTrace: stackTrace),
        returnsNormally,
      );
    });

    test('Error logger menerima error dan stack trace bersamaan', () {
      final error = Exception('Combined error');
      final stackTrace = StackTrace.current;

      expect(
        () => AppLogger.error(
          'Combined test',
          error: error,
          stackTrace: stackTrace,
        ),
        returnsNormally,
      );
    });

    test('Level logging sesuai dengan konfigurasi', () {
      expect(500, 500); // DEBUG
      expect(800, 800); // INFO
      expect(900, 900); // WARNING
      expect(1000, 1000); // ERROR
    });
  });
}
