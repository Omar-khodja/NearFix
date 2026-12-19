import 'dart:io';

import 'package:dart_either/dart_either.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/shope/model/service_menu_model.dart';
import 'package:geolocator/geolocator.dart';

abstract class ShopeServiceDatasource {
  Future<Either<String, String>> addToServiceMenu(ServiceMenuModel item);
  Future<Either<String, void>> editServiceMenu(ServiceMenuModel item);

  Future<Either<String, void>> deleteFromServiceMenu(String id);

  Future<Either<String, List<ServiceMenuModel>>> featchMenu({String? id});
  Future<Either<String, ShopModel>> featchShop();
  Future<Either<String, String>> getCurrentLocation();
  Future<Either<String, String>> saveChanges(ShopModel shop, File? image);
  Future<Either<String, void>> openOrClose(bool isOpen);
  Future<Either<String, void>> startLiveLocation({
    void Function(Position position)? onUpdate,
    void Function(String error)? onError,
  });
  Future<void> stopLiveLocation();
}
