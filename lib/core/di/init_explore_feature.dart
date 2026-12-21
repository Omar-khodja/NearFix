import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/core/service/location_service.dart';
import 'package:fixnear/core/service/phone_service.dart';
import 'package:fixnear/features/explore/controller/explore_cubit.dart';
import 'package:fixnear/features/explore/service/explore_service.dart';
import 'package:fixnear/features/explore/service/explore_service_datasource.dart';
import 'package:get_it/get_it.dart';

void initExploreFeature(GetIt sl) async {
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<PhoneService>(() => const PhoneService());
  sl.registerLazySingleton<ExploreServiceDatasource>(
    () => ExploreService(
      errorHandler: sl<FirebaseErrorHandler>(),
      locations: sl<LocationService>(),
      firestoreInstance: sl<FirebaseFirestore>(),
      dio: sl<Dio>(),
    ),
  );
  sl.registerFactory<ExploreCubit>(
    () => ExploreCubit(
      exploreService: sl<ExploreServiceDatasource>(),
      phoneService: sl<PhoneService>(),
      errorHandler: sl<FirebaseErrorHandler>(),
    ),
  );
}
