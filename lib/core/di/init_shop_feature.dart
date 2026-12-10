import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/core/service/location_service.dart';
import 'package:fixnear/features/shope/controler/serviceMenu_cubit/service_menu_cubit.dart';
import 'package:fixnear/features/shope/controler/shop_cubit/shop_cubit.dart';
import 'package:fixnear/features/shope/service/shop_service.dart';
import 'package:fixnear/features/shope/service/shop_service_datasource.dart';
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';

void initShopFeature(GetIt sl) async {
  sl.registerLazySingleton<ShopeServiceDatasource>(
    () => ShopeService(
      location: sl<LocationService>(),
      errorHandler: sl<FirebaseErrorHandler>(),
      firebaseFirestore: sl<FirebaseFirestore>(),
      auth: sl<FirebaseAuth>(),
      storage: sl<FirebaseStorage>(),
    ),
  );
  sl.registerFactory<ServiceMenuCubit>(
    () => ServiceMenuCubit(datasource: sl<ShopeServiceDatasource>()),
  );
  sl.registerFactory<ShopCubit>(
    () => ShopCubit(
      service: sl<ShopeServiceDatasource>(),
      imagePicker: sl<ImagePicker>(),
    ),
  );
}
