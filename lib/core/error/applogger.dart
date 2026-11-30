import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

class AppLogger {
  AppLogger._();

  static void info(String message, {String tag = 'APP'}) {
    developer.log(message, name: tag);
  }

  static void warning(String message, {String tag = 'APP'}) {
    developer.log('⚠️ $message', name: tag);
  }

  static void error(
    String message, {
    String tag = 'APP',
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(message, name: tag, error: error, stackTrace: stackTrace);
  }

  static void debug(String message, {String tag = 'APP'}) {
    if (kDebugMode) {
      developer.log('🐛 $message', name: tag);
    }
  }
}
