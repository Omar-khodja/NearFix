import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:fixnear/core/error/error_handler_service.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/service/location_service.dart';
import 'package:fixnear/features/explore/model/route_info_model.dart';
import 'package:fixnear/features/explore/service/explore_service_datasource.dart';
import 'package:fixnear/features/notification/model/notification_request_model.dart';
import 'package:geolocator/geolocator.dart';

class ExploreService implements ExploreServiceDatasource {
  ExploreService({
    required this.firestoreInstance,
    required this.errorHandler,
    required this.locations,
  });
  final FirebaseFirestore firestoreInstance;
  final ErrorHandlerService errorHandler;
  final LocationService locations;

  @override
  Future<Either<String, Position>> getCurrentLocation() async {
    final positionResult = await locations.determinePosition();
    return positionResult.fold(
      ifLeft: (value) => Left(errorHandler.handleExceptions(value)),
      ifRight: (position) => Right(position),
    );
  }

  @override
  Future<Either<String, List<ShopModel>>> getNearShops() async {
    try {
      final response = await firestoreInstance
          .collection("Shops")
          .where("IsOpen", isEqualTo: true)
          .get();
      final shopList = response.docs
          .map((e) => ShopModel.fromJson(e.data(), e.id))
          .toList();
      return Right(shopList);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, RouteInfoModel>> getDistance({
    required double userLng,
    required double userLat,
    required double shopLng,
    required double shopLat,
  }) async {
    try {
      final route = await locations.getDistance(
        userLng: userLng,
        userLat: userLat,
        shopLng: shopLng,
        shopLat: shopLat,
      );

      return Right(route);
    } on DioException catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Either<String, Stream<List<ShopModel>>> trackShopMobileRepair(
    List<ShopModel> shops,
  ) {
    final shopsId = shops.map((e) => e.id).toList();
    if (shopsId.isEmpty) {
      return Right(Stream.value([]));
    }
    try {
      return Right(
        firestoreInstance
            .collection("Shops")
            .where(FieldPath.documentId, whereIn: shopsId)
            .snapshots()
            .map((snaoShot) {
              return snaoShot.docs
                  .map((doc) => ShopModel.fromJson(doc.data(), doc.id))
                  .toList();
            }),
      );
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, void>> sendReservationResquest(
    String shopid,
    NotificationRequestModel user,
  ) async {
    try {
      final requestsRef = firestoreInstance
          .collection("Notification")
          .doc(shopid)
          .collection("Request");

      // Check for an existing pending request
      final existingRequest = await requestsRef
          .where("UserId", isEqualTo: user.userid)
          .where("State", isEqualTo: false)
          .limit(1)
          .get();

      // User already has a pending request
      if (existingRequest.docs.isNotEmpty) {
        return const Left("You already have a pending reservation request.");
      }

      // Create a new request
      await requestsRef.add(user.toJson());

      return const Right(null);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }
}
