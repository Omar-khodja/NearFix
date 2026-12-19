import 'dart:async';

import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/service/phone_service.dart';
import 'package:fixnear/features/explore/controller/explore_cubit_state.dart';
import 'package:fixnear/features/explore/model/selected_shop_model.dart';
import 'package:fixnear/features/explore/service/explore_service_datasource.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:toastification/toastification.dart';

class ExploreCubit extends Cubit<ExploreCubitState> {
  final ExploreServiceDatasource exploreService;
  final PhoneService phoneService;
  StreamSubscription<List<ShopModel>>? _subscription;

  ExploreCubit({required this.exploreService, required this.phoneService})
    : super(const ExploreInitial());
  Future<void> getCurrentLocation() async {
    final result = await exploreService.getCurrentLocation();
    result.fold(
      ifLeft: (error) =>
          Toastification().show(title: Text(error), type: .error),
      ifRight: (location) async {
        await _getNearShops(location);
      },
    );
  }

  Future<void> _getNearShops(Position userLocation) async {
    final result = await exploreService.getNearShops();
    result.fold(
      ifLeft: (error) => emit(ExploreErrorState(errorMessage: error)),
      ifRight: (shops) {
        final nearShops = _filterNearbyShops(
          shops,
          userLocation.latitude,
          userLocation.longitude,
        );
        emit(
          ExploreHaveLocationsState(
            currentLocation: userLocation,
            shops: nearShops,
          ),
        );
        _listenToNearbyMobileShops(nearShops);
      },
    );
  }

  void _listenToNearbyMobileShops(List<ShopModel> nearbyShops) {
    _subscription?.cancel();
    final currentstate = (state as ExploreHaveLocationsState);
    final fixShop = nearbyShops
        .where((element) => element.shopType == "Shop")
        .toList();
    final mobile = nearbyShops
        .where((element) => element.shopType == "Mobile")
        .toList();
    _subscription = exploreService
        .trackShopMobileRepair(mobile)
        .listen(
          (mobileShops) {
            emit(currentstate.copyWith(shops: [...mobileShops, ...fixShop]));
          },
          onError: (error) {
            Toastification().show(title: Text(error), type: .error);
          },
        );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }

  void selectedShop(ShopModel shop, double userLat, double userLng) async {
    final response = await exploreService.getDistance(
      userLng: userLng,
      userLat: userLat,
      shopLng: shop.longitude,
      shopLat: shop.latitude,
    );
    response.fold(
      ifLeft: (value) => Toastification().show(
        title: const Text("Failed to get distance"),
        type: .warning,
      ),
      ifRight: (value) {
        if (state is ExploreHaveLocationsState) {
          final current = state as ExploreHaveLocationsState;
          final distance = distanceConvertor(value.distanceMeters);
          final duration = timeConvertor(value.durationSeconds);
          emit(
            current.copyWith(
              selectedShop: SelectedShopModel(
                distance: distance,
                duration: duration,
                shop: shop,
              ),
            ),
          );
        }
      },
    );
  }

  String distanceConvertor(double distance) {
    if (distance < 1000) return "$distance m";

    final km = distance / 1000;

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
