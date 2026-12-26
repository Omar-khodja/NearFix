import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/core/error/error_handler_service.dart';
import 'package:fixnear/core/service/location_service.dart';
import 'package:fixnear/core/service/phone_service.dart';
import 'package:fixnear/features/notification/controller/cubit/accept_notification_cubit.dart';
import 'package:fixnear/features/notification/controller/request_notification_cubit/request_notification_cubit.dart';
import 'package:fixnear/features/notification/service/notification_base_datasource.dart';
import 'package:fixnear/features/notification/service/notification_service.dart';
import 'package:fixnear/features/shop/service/shop_service.dart';
import 'package:fixnear/features/shop/service/shop_service_datasource.dart';
import 'package:get_it/get_it.dart';

void initNotificationFeature(GetIt sl) {
  sl.registerLazySingleton<NotificationBaseDatasource>(
    () => NotificationService(
      errorHandler: sl<ErrorHandlerService>(),
      firestoreinstance: sl<FirebaseFirestore>(),
      authInstance: sl<FirebaseAuth>(),
    ),
  );
  sl.registerFactory<RequestNotificationCubit>(
    () => RequestNotificationCubit(
      phoneservice: sl<PhoneService>(),
      locationService: sl<LocationService>(),
      service: sl<NotificationBaseDatasource>(),
      shopService: sl<ShopServiceDatasource>(),
    ),
  );
  sl.registerFactory<AcceptNotificationCubit>(
    () => AcceptNotificationCubit(
      phoneservice: sl<PhoneService>(),
      locationService: sl<LocationService>(),
      service: sl<NotificationBaseDatasource>(),
      shopService: sl<ShopServiceDatasource>(),
    ),
  );
}
