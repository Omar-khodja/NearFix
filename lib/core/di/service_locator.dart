import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fixnear/core/controller/language_cubit/language_cubit.dart';
import 'package:fixnear/core/controller/theme_cubit/theme_cubit.dart';
import 'package:fixnear/core/di/init_auth_feature.dart';
import 'package:fixnear/core/di/init_explore_feature.dart';
import 'package:fixnear/core/di/init_notification_feature.dart';
import 'package:fixnear/core/di/init_shop_feature.dart';
import 'package:fixnear/core/error/error_handler_service.dart';
import 'package:fixnear/core/service/firebase_notification_service.dart';
import 'package:fixnear/core/service/local_storage_service.dart';
import 'package:fixnear/core/service/location_service.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  sl.registerLazySingleton<FirebaseStorage>(() => FirebaseStorage.instance);

  sl.registerLazySingleton<ErrorHandlerService>(
    () => const ErrorHandlerService(),
  );
  sl.registerLazySingleton<SharedPreferencesAsync>(
    () => SharedPreferencesAsync(),
  );
  sl.registerLazySingleton<LocalStoragePreferenceService>(
    () => LocalStoragePreferenceService(prefs: sl<SharedPreferencesAsync>()),
  );
  sl.registerLazySingleton<LanguageCubit>(
    () =>
        LanguageCubit(localStorageService: sl<LocalStoragePreferenceService>()),
  );
  sl.registerLazySingleton<ThemeCubit>(
    () => ThemeCubit(localStorage: sl<LocalStoragePreferenceService>()),
  );
  sl.registerLazySingleton<Geocoding>(() => Geocoding());
  sl.registerLazySingleton<LocationService>(
    () => LocationService(geocoding: sl<Geocoding>(), dio: sl<Dio>()),
  );
  sl.registerLazySingleton<ImagePicker>(() => ImagePicker());
  sl.registerLazySingleton<FirebaseMessaging>(() => FirebaseMessaging.instance);
  sl.registerLazySingleton<FirebaseNotificationService>(
    () => FirebaseNotificationService(messaging: sl<FirebaseMessaging>()),
  );
  initAuthFeature(sl);
  initExploreFeature(sl);
  initShopFeature(sl);
  initNotificationFeature(sl);
}
