import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/service/phone_service.dart';
import 'package:fixnear/features/explore/controler/explore_cubit_state.dart';
import 'package:fixnear/features/explore/model/seletedshop_model.dart';
import 'package:fixnear/features/explore/service/explore_service_datasource.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:toastification/toastification.dart';

class ExploreCubit extends Cubit<ExploreCubitState> {
  final ExploreServiceDatasource exploreService;
  final PhoneService phoneService;

  ExploreCubit({required this.exploreService, required this.phoneService})
    : super(const ExploreInitial());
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
          final distance = distenceConvertor(value.distanceMeters);
          final duration = timeConvertor(value.durationSeconds);
          emit(
            current.copyWith(
              selectedShop: SeletedShopModel(
                distence: distance,
                duration: duration,
                shop: shop,
              ),
            ),
          );
        }
      },
    );
  }

  String distenceConvertor(double distence) {
    if (distence < 1000) return "$distence m";

    final km = distence / 1000;

    return "${km.toStringAsFixed(1)} Km";
  }

  String timeConvertor(double time) {
    final min = time / 60;
    if (min < 60) return "${min.toStringAsFixed(0)} min";

    final h = min / 60;

    return "${h.toStringAsFixed(2)} h";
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

  Future<void> callPhone(String number) async {
    await phoneService.callNumber(number);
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
