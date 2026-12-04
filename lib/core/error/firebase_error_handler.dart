import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/core/error/exceptions.dart';

class FirebaseErrorHandler {
  new();
  String handleExeptions(Object error) {
    switch (error) {
      case FirebaseException():
        AppLogger.error(
          error.message ?? 'Firebase error',
          error: error,
          tag: error.plugin,
          stackTrace: error.stackTrace,
        );
        return error.message ?? 'Firebase error occurred';
      case LocationServiceDisabled():
        AppLogger.error('location service is disabled', error: error);
        return "Location service is disabled. Please enable it to continue.";

      case LocationPermissionDeniedException():
        AppLogger.error('location service is denied', error: error);
        return "Location permission has been denied.";

      case LocationPermissionDeniedForeverException():
        AppLogger.error('location service is permanently denied', error: error);
        return "Location permission has been permanently denied. Please open the app settings and grant permission.";
      default:
        AppLogger.error(error.toString(), error: error);

        return 'An unknown error occurred';
    }
  }
}
