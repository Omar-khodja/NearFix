import 'package:dart_either/dart_either.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/notification/model/notification_request_model.dart';

abstract class NotificationBaseDatasource {
  Future<Either<String, List<NotificationRequestModel>>>
  featchAllNotification();
  Future<Either<String, void>> acceptRequest(
    String notid,
    String clientId,
    ShopModel shop,
  );
  Future<Either<String, void>> cancelRequest(String notid);
  Future<Either<String, ShopModel>> fetchShop();
}
