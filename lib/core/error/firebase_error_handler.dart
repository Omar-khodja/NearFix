import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/core/error/applogger.dart';

class FirebaseErrorHandler {
  new();
  String handleExeptions(Object error) {
    if (error is FirebaseException) {
      AppLogger.error(
        error.message ?? 'Firebase error',
        error: error,
        tag: error.plugin,
        stackTrace: error.stackTrace,
      );
      return error.message ?? 'Firebase error occurred';
    }
    AppLogger.error(error.toString(), error: error);

    return 'An unknown error occurred';
  }
}
