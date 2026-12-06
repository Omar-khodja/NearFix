import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/features/shope/controler/cubit/service_menu_cubit.dart';
import 'package:fixnear/features/shope/service/shop_service.dart';
import 'package:fixnear/features/shope/service/shop_service_datasource.dart';
import 'package:get_it/get_it.dart';

void initShopFeature(GetIt sl) async {
  sl.registerLazySingleton<ShopeServiceDatasource>(
    () => ShopeService(
      errorHandler: sl<FirebaseErrorHandler>(),
      firebaseFirestore: sl<FirebaseFirestore>(),
      auth: sl<FirebaseAuth>()
    ),
  );
  sl.registerLazySingleton<ServiceMenuCubit>(
    () => ServiceMenuCubit(datasource: sl<ShopeServiceDatasource>()),
  );
}
