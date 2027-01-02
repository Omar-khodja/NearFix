import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/dart_either.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/core/error/error_handler_service.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/service/location_service.dart';
import 'package:fixnear/features/shop/model/service_menu_model.dart';
import 'package:fixnear/features/shop/service/shop_service_datasource.dart';
import 'package:geolocator/geolocator.dart';

class ShopService implements ShopServiceDatasource {
  ShopService({
    required this.errorHandler,
    required this.firebaseFirestore,
    required this.auth,
    required this.location,
    required this.storage,
  });
  final FirebaseFirestore firebaseFirestore;
  final ErrorHandlerService errorHandler;
  final FirebaseAuth auth;
  final LocationService location;
  final FirebaseStorage storage;
  @override
  Future<Either<String, String>> addToServiceMenu(ServiceMenuModel item) async {
    try {
      final userId = auth.currentUser?.uid;
      final response = await firebaseFirestore
          .collection("ServiceMenu")
          .doc(userId)
          .collection("Menu")
          .add(item.toJson());

      return Right(response.id);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, List<ServiceMenuModel>>> fetchMenu({String? id}) async {
    try {
      String? userId;
      if (id == null) {
        AppLogger.i("user id");
        userId = auth.currentUser!.uid;
      } else {
        AppLogger.i("owner id");
        userId = id;
      }

      final response = await firebaseFirestore
          .collection("ServiceMenu")
          .doc(userId)
          .collection("Menu")
          .get();
      final List<ServiceMenuModel> services = response.docs
          .map((item) => ServiceMenuModel.fromJson(item.data(), item.id))
          .toList();

      return Right(services);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, void>> editServiceMenu(ServiceMenuModel item) async {
    try {
      final userId = auth.currentUser?.uid;

      await firebaseFirestore
          .collection("ServiceMenu")
          .doc(userId)
          .collection("Menu")
          .doc(item.id)
          .update(item.toJson());

      return const Right(null);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, void>> deleteFromServiceMenu(String id) async {
    try {
      final userId = auth.currentUser?.uid;

      await firebaseFirestore
          .collection("ServiceMenu")
          .doc(userId)
          .collection("Menu")
          .doc(id)
          .delete();

      return const Right(null);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, ShopModel>> fetchShop(String? shopid) async {
    try {
      final usrId = shopid ?? auth.currentUser?.uid;
      final shop = await firebaseFirestore.collection("Shops").doc(usrId).get();
      return Right(ShopModel.fromJson(shop.data()!, shop.id));
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, Map<String, dynamic>>> getCurrentLocation() async {
    final reponse = await location.determinePosition();
    return reponse.fold(
      ifLeft: (error) => Left(errorHandler.handleExceptions(error)),
      ifRight: (position) async {
        final address = await location.getCityName(
          position.latitude,
          position.longitude,
        );

        return Right({
          "cityName": address,
          "latitude": position.latitude,
          "longitude": position.longitude,
        });
      },
    );
  }

  @override
  Future<Either<String, String>> saveChanges({
    required ShopModel shop,
    File? image,
    List<File?>? shopImages,
  }) async {
    String? imgurl;
    try {
      final userId = auth.currentUser!.uid;
      if (image != null) {
        final storageRef = storage.ref().child("ShopProfile").child(userId);
        await storageRef.putFile(image);
        imgurl = await storageRef.getDownloadURL();
      }
      List<String>? imageUrls = [];
      final files = shopImages?.whereType<File>().toList() ?? [];
      if (files.isNotEmpty && shop.shopType == "Shop") {
        imageUrls = await Future.wait(
          files.asMap().entries.map((entry) async {
            final ref = storage
                .ref()
                .child("ShopImages")
                .child(userId)
                .child("${entry.key}.jpg");
            await ref.putFile(entry.value);
            return ref.getDownloadURL();
          }),
        );
      }
      final updatedShop = shop.copyWith(
        imageUrl: imgurl,
        shopImages: imageUrls,
      );
      firebaseFirestore
          .collection("Shops")
          .doc(userId)
          .update(updatedShop.toJson());
      return const Right("Shop Editd Successfully");
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, void>> openOrClose(bool isOpen) async {
    AppLogger.i(isOpen.toString());
    try {
      final userId = auth.currentUser!.uid;
      firebaseFirestore.collection("Shops").doc(userId).update({
        "IsOpen": isOpen,
      });
      return const Right(null);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<Either<String, void>> startLiveLocation({
    void Function(Position position)? onUpdate,
    void Function(String error)? onError,
  }) async {
    try {
      final userId = auth.currentUser!.uid;
      final shopRef = firebaseFirestore.collection("Shops").doc(userId);

      Position? lastSaved;
      Position? lastGeocoded;

      double metersFrom(Position a, Position b) => Geolocator.distanceBetween(
        a.latitude,
        a.longitude,
        b.latitude,
        b.longitude,
      );

      await location.startTracking(
        onUpdate: (position) async {
          onUpdate?.call(position);
          try {
            // don't pay for a write if the shop hasn't really moved
            if (lastSaved != null && metersFrom(lastSaved!, position) < 20) {
              return;
            }

            await shopRef.update({
              "Latitude": position.latitude,
              "Longitude": position.longitude,
            });
            lastSaved = position;

            if (lastGeocoded == null ||
                metersFrom(lastGeocoded!, position) >= 200) {
              final address = await location.getCityName(
                position.latitude,
                position.longitude,
              );
              await shopRef.update({"Address": address});
              lastGeocoded = position;
            }
          } catch (e) {
            onError?.call(errorHandler.handleExceptions(e));
          }
        },
        onError: (e) => onError?.call(errorHandler.handleExceptions(e)),
      );
      return const Right(null);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  @override
  Future<void> stopLiveLocation() => location.stopTracking();
}
