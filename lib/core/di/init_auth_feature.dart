import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/core/controler/auth%20cubit/auth_cubit.dart';
import 'package:fixnear/features/Auth/service/auth_fiirebase_service.dart';
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';

void initAuthFeature(GetIt sl) async {
  sl.registerLazySingleton<AuthFirebaseService>(
    () => AuthFirebaseService(
      errorHandler: sl<FirebaseErrorHandler>(),
      firebaseAuthInstance: sl<FirebaseAuth>(),
      firestoreInstance: sl<FirebaseFirestore>(),
      storage: sl<FirebaseStorage>(),
    ),
  );
  sl.registerFactory<AuthCubit>(
    () => AuthCubit(
      service: sl<AuthFirebaseService>(),
      firebaseAuthInstance: sl<FirebaseAuth>(),
      imagePicker: sl<ImagePicker>(),
    ),
  );
}
