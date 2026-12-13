import 'package:dart_either/dart_either.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:geolocator/geolocator.dart';

abstract class ExploreServiceDatasource {
  new();
  Future<Either<String, Position>> getCurrentLocation();
  Future<Either<String, List<ShopModel>>> getNearShops();
}
