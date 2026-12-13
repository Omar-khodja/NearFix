import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/dart_either.dart';
import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/service/location_service.dart';
import 'package:fixnear/features/explore/service/explore_service_datasource.dart';
import 'package:geolocator/geolocator.dart';

class ExploreService implements ExploreServiceDatasource {
  ExploreService({
    required this.firestoreInstance,
    required this.errorHandler,
    required this.locations,
  });
  final FirebaseFirestore firestoreInstance;
  final FirebaseErrorHandler errorHandler;
  final LocationService locations;
  @override
  Future<Either<String, Position>> getCurrentLocation() async {
    final positionResult = await locations.determinePosition();
    return positionResult.fold(
      ifLeft: (value) => Left(errorHandler.handleExeptions(value)),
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
      return Left(errorHandler.handleExeptions(e));
    }
  }
}
