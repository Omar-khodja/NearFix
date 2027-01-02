import 'dart:io';

import 'package:dart_either/dart_either.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/shop/model/service_menu_model.dart';
import 'package:geolocator/geolocator.dart';

abstract class ShopServiceDatasource {
  Future<Either<String, String>> addToServiceMenu(ServiceMenuModel item);
  Future<Either<String, void>> editServiceMenu(ServiceMenuModel item);
  Future<Either<String, void>> deleteFromServiceMenu(String id);
  Future<Either<String, List<ServiceMenuModel>>> fetchMenu({String? id});
  Future<Either<String, ShopModel>> fetchShop(String? shopid);
  Future<Either<String, Map<String, dynamic>>> getCurrentLocation();
  Future<Either<String, ShopModel>> saveChanges(
    {required ShopModel shop,
    File? image,
    List<File?>? shopImages,
  });
  Future<Either<String, void>> openOrClose(bool isOpen);
  Future<Either<String, void>> startLiveLocation({
    void Function(Position position)? onUpdate,
    void Function(String error)? onError,
  });
  Future<void> stopLiveLocation();
}
