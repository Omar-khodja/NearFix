import 'package:dart_either/dart_either.dart';
import 'package:fixnear/features/notification/model/notification_model.dart';

abstract class NotificationBaseDatasource {
  Future<Either<String, NotificationModel>> featchAllNotification(String shopId);
}
