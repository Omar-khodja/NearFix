import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/dart_either.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/core/error/error_handler_service.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/notification/model/notification_accept_model.dart';
import 'package:fixnear/features/notification/model/notification_request_model.dart';
import 'package:fixnear/features/notification/service/notification_base_datasource.dart';

class NotificationService implements NotificationBaseDatasource {
  new({
    required this.errorHandler,
    required this.firestoreinstance,
    required this.authInstance,
  });
  final ErrorHandlerService errorHandler;
  final FirebaseAuth authInstance;
  final FirebaseFirestore firestoreinstance;
  @override
  Future<Either<String, void>> acceptRequest(
    String notid,
    String clientId,
    ShopModel shop,
  ) async {
    try {
      await _sentNotificatinToClient(clientId, shop);
      await firestoreinstance
          .collection("Notification")
          .doc(shop.ownerId)
          .collection("Request")
          .doc(notid)
          .update({"State": true});
      return const Right(null);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  Future<void> _sentNotificatinToClient(String userId, ShopModel shop) async {
    try {
      await firestoreinstance
          .collection("Notification")
          .doc(shop.ownerId)
          .collection("AcceptedRequest")
          .add(
            NotificationAccepttModel(
              shopName: shop.shopName,
              shopId: shop.ownerId,
              accepteDate: DateTime.now(),
              phoneNumber: shop.phoneNumber,
            ).toJson(),
          );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Either<String, void>> cancelRequest(String notid) async {
    try {
      final userId = authInstance.currentUser!.uid;
      await firestoreinstance
          .collection("Notification")
          .doc(userId)
          .collection("Request")
          .doc(notid)
          .delete();
      return const Right(null);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, List<NotificationRequestModel>>>
  featchAllNotification() async {
    try {
      final userId = authInstance.currentUser!.uid;
      final response = await firestoreinstance
          .collection("Notification")
          .doc(userId)
          .collection("Request")
          .get();

      final List<NotificationRequestModel> notificationList = response.docs
          .map(
            (item) => NotificationRequestModel.fromJson(item.data(), item.id),
          )
          .toList();
      return Right(notificationList);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, ShopModel>> fetchShop() async {
    try {
      final usrId = authInstance.currentUser?.uid;
      final shop = await firestoreinstance.collection("Shops").doc(usrId).get();
      if (shop.data() == null) {
        return Left(errorHandler.handleExceptions("you don't have a shop"));
      }
      return Right(ShopModel.fromJson(shop.data()!, shop.id));
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }
}
