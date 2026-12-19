import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/core/error/exceptions.dart';

class FirebaseErrorHandler {
  const FirebaseErrorHandler();
  String handleExceptions(Object error) {
    switch (error) {
      case FirebaseException():
        AppLogger.e(
          error.message ?? 'Firebase error',
          error: error,
          stackTrace: error.stackTrace,
        );
        return handleFirebaseExceptions(error);
      case LocationServiceDisabled():
        AppLogger.e('location service is disabled', error: error);
        return "Location service is disabled. Please enable it to continue.";

      case LocationPermissionDeniedException():
        AppLogger.e('location service is denied', error: error);
        return "Location permission has been denied.";

      case LocationPermissionDeniedForeverException():
        AppLogger.e('location service is permanently denied', error: error);
        return "Location permission has been permanently denied. Please open the app settings and grant permission.";
      default:
        AppLogger.e(error.toString(), error: error);

        return 'An unknown error occurred';
    }
  }

  String handleFirebaseExceptions(FirebaseException error) {
    switch (error.code) {
      case 'invalid-verification-code':
        return 'The verification code is invalid';

      case 'session-expired':
        return 'The verification code has expired. Please request a new code';

      case 'invalid-phone-number':
        return 'The phone number is invalid';

      case 'too-many-requests':
        return 'Too many requests. Please try again later';

      case 'quota-exceeded':
        return 'SMS quota exceeded. Please try again later';

      case 'network-request-failed':
        return 'Please check your internet connection';

      case 'credential-already-in-use':
        return 'This phone number is already associated with another account';

      case 'operation-not-allowed':
        return 'Phone authentication is not enabled';

      case 'app-not-authorized':
        return 'This app is not authorized to use Firebase Authentication';

      case 'invalid-app-credential':
        return 'Invalid app credentials';

      default:
        return error.message ?? 'Authentication failed';
    }
  }
}
