import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/explore/controler/explore_cubit_state.dart';
import 'package:fixnear/features/explore/model/seletedshop_model.dart';
import 'package:fixnear/features/explore/service/explore_service_datasource.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:toastification/toastification.dart';

class ExploreCubit extends Cubit<ExploreCubitState> {
  final ExploreServiceDatasource exploreService;
  ExploreCubit({required this.exploreService}) : super(const ExploreInitial());
  Future<void> getCurrentLocation() async {
    final result = await exploreService.getCurrentLocation();
    result.fold(
      ifLeft: (error) =>
          Toastification().show(title: Text(error), type: .error),
      ifRight: (location) async {
        await getNearShops(location);
        emit(ExploreHaveLocationsState(currentLocation: location));
      },
    );
  }

  void selectedShop(ShopModel shop, double userLat, double userLng) async {
    AppLogger.i("im here");
    final response = await exploreService.getDistance(
      userLng: userLng,
      userLat: userLat,
      shopLng: shop.longitude,
      shopLat: shop.latitude,
    );
    response.fold(
      ifLeft: (value) =>
          Toastification().show(title: const Text("Faild to get distance")),
      ifRight: (value) {
        if (state is ExploreHaveLocationsState) {
          final current = state as ExploreHaveLocationsState;
          final distance = value.distanceMeters / 1000;
          final duration = value.durationSeconds / 60 / 60;
          emit(
            current.copyWith(
              selectedShop: SeletedShopModel(
                routeInfo: value.copyWith(
                  distanceMeters: distance,
                  durationSeconds: duration,
                ),
                shop: shop,
              ),
            ),
          );
        }
      },
    );
  }

  void emptySelectedShop() {
    if (state is ExploreHaveLocationsState) {
      final current = state as ExploreHaveLocationsState;
      emit(
        ExploreHaveLocationsState(
          currentLocation: current.currentLocation,
          shops: current.shops,
        ),
      );
    }
  }

  Future<void> getNearShops(Position userLoaction) async {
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
