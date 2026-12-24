import 'package:dart_either/dart_either.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/explore/model/route_info_model.dart';
import 'package:fixnear/features/notification/model/notification_request_model.dart';
import 'package:geolocator/geolocator.dart';

abstract class ExploreServiceDatasource {
  Future<Either<String, Position>> getCurrentLocation();
  Future<Either<String, List<ShopModel>>> getNearShops();
  Future<Either<String, RouteInfoModel>> getDistance({
    required double userLng,
    required double userLat,
    required double shopLng,
    required double shopLat,
  });
  Either<String, Stream<List<ShopModel>>> trackShopMobileRepair(
    List<ShopModel> shops,
  );
  Future<Either<String, void>> sendReservationResquest(
    String shopid,
    NotificationRequestModel user,
  );
}
