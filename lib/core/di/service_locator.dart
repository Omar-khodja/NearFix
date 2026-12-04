import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/core/controler/language%20cubit/language_cubit.dart';
import 'package:fixnear/core/di/init_auth_feature.dart';
import 'package:fixnear/core/di/init_explore_feature.dart';
import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/core/service/local_storage_service.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  sl.registerLazySingleton<FirebaseErrorHandler>(() => FirebaseErrorHandler());
  sl.registerLazySingleton<LocalStorageService>(() => LocalStorageService());
  sl.registerLazySingleton<LanguageCubit>(() => LanguageCubit(localStorageService: sl<LocalStorageService>()));
  initAuthFeature(sl);
  initExploreFeature(sl);
}
