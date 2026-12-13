import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/explore/controler/explore_cubit_state.dart';
import 'package:fixnear/features/explore/service/explore_service_datasource.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

class ExploreCubit extends Cubit<ExploreCubitState> {
  final ExploreServiceDatasource exploreService;
  ExploreCubit({required this.exploreService}) : super(const ExploreInitial());
  Future<void> getCurrentLocation() async {
    emit(const ExploreInitial());
    final result = await exploreService.getCurrentLocation();
    result.fold(
      ifLeft: (error) => emit(ExploreErrorState(errorMessage: error)),
      ifRight: (location) async {
        await getNearShops(location);
        emit(ExploreHaveLocationsState(currentLocation: location));
      },
    );
  }

  Future<void> getNearShops(Position userLoaction) async {
    emit(const ExploreInitial());
    final result = await exploreService.getNearShops();
    result.fold(
      ifLeft: (error) => emit(ExploreErrorState(errorMessage: error)),
      ifRight: (shops) {
        final nearShops = _filterNearbyShops(
          shops,
          userLoaction.latitude,
          userLoaction.longitude,
        );
        emit(
          ExploreHaveLocationsState(
            currentLocation: userLoaction,
            shops: nearShops,
          ),
        );
      },
    );
  }

  List<ShopModel> _filterNearbyShops(
    List<ShopModel> shops,
    double userLat,
    double userLng,
  ) {
    return shops.where((shop) {
      final distanceInMeters = Geolocator.distanceBetween(
        userLat,
        userLng,
        shop.latitude,
        shop.longitude,
      );

      return distanceInMeters <= 10000; // 10 km
    }).toList();
  }
}
