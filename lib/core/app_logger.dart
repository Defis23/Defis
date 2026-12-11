
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

class AppLogger {
  static const String _name = 'ROBSPACE';

  // Menyamarkan informasi sensitif dalam pesan log.
  static String _sanitize(String message) {
    var safeMessage = message;

    // Menyamarkan alamat email.
    safeMessage = safeMessage.replaceAll(
      RegExp(
        r'[\w.+-]+@[\w.-]+\.[a-zA-Z]{2,}',
      ),
      '[EMAIL_REDACTED]',
    );

    // Menyamarkan password, token, API key, dan secret.
    safeMessage = safeMessage.replaceAll(
      RegExp(
        r'(password|passwd|access_token|refresh_token|token|authorization|api_key|secret)\s*[:=]\s*[^\s,;]+',
        caseSensitive: false,
      ),
      '[SENSITIVE_DATA_REDACTED]',
    );

    return safeMessage;
  }

  static void debug(String message) {
    _log('DEBUG', message, 500);
  }

  static void info(String message) {
    _log('INFO', message, 800);
  }

  static void warning(String message) {
    _log('WARNING', message, 900);
  }

  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    // Logging hanya aktif dalam mode debug.
    if (!kDebugMode) return;

    final safeMessage = _sanitize(message);
    final errorType = error?.runtimeType;

    final logMessage = errorType == null
        ? '[$_name][ERROR] $safeMessage'
        : '[$_name][ERROR] $safeMessage [ErrorType: $errorType]';

    debugPrint(logMessage);

    // Tidak mencetak isi error maupun stack trace.
    developer.log(
      logMessage,
      name: _name,
      level: 1000,
    );
  }

  static void _log(String levelName, String message, int level) {
    // Logging hanya aktif dalam mode debug.
    if (!kDebugMode) return;

    final safeMessage = _sanitize(message);
    final logMessage = '[$_name][$levelName] $safeMessage';

    debugPrint(logMessage);

    developer.log(
      logMessage,
      name: _name,
      level: level,
    );
  }
}
