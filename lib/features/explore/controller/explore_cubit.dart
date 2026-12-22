import 'dart:async';

import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/service/phone_service.dart';
import 'package:fixnear/features/explore/controller/explore_cubit_state.dart';
import 'package:fixnear/features/explore/model/selected_shop_model.dart';
import 'package:fixnear/features/explore/service/explore_service_datasource.dart';
import 'package:fixnear/features/notification/model/notification_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:toastification/toastification.dart';

class ExploreCubit extends Cubit<ExploreCubitState> {
  final ExploreServiceDatasource exploreService;
  final PhoneService phoneService;
  final FirebaseErrorHandler errorHandler;
  StreamSubscription<List<ShopModel>>? _subscription;

  ExploreCubit({
    required this.exploreService,
    required this.phoneService,
    required this.errorHandler,
  }) : super(const ExploreInitial());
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
    _subscription = null;

    final fixedShops = nearbyShops
        .where((shop) => shop.shopType == "Shop")
        .toList();

    final mobileShops = nearbyShops
        .where((shop) => shop.shopType == "Mobile")
        .toList();

    exploreService
        .trackShopMobileRepair(mobileShops)
        .fold(
          ifLeft: (message) {
            Toastification().show(
              title: Text(message),
              type: ToastificationType.error,
            );
          },
          ifRight: (stream) {
            _subscription = stream.listen(
              (updatedMobileShops) {
                if (isClosed) return;

                final currentState = state;

                if (currentState is! ExploreHaveLocationsState) return;

                emit(
                  currentState.copyWith(
                    shops: [...fixedShops, ...updatedMobileShops],
                  ),
                );
              },
              onError: (Object error) {
                if (isClosed) return;

                final message = errorHandler.handleExceptions(error);

                Toastification().show(
                  title: Text(message),
                  type: ToastificationType.error,
                );
              },
            );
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
          final distance = _distanceConvertor(value.distanceMeters);
          final duration = _timeConvertor(value.durationSeconds);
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

  String _distanceConvertor(double distance) {
    if (distance < 1000) return "$distance m";

    final km = distance / 1000;

    return "${km.toStringAsFixed(1)} Km";
  }

  String _timeConvertor(double time) {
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

  Future<void> sendRequest(String shopId, NotificationModel user) async {
    final response = await exploreService.sendReservationResquest(shopId, user);
    response.fold(
      ifLeft: (value) =>
          Toastification().show(title: Text(value), type: .warning),
      ifRight: (value) {
        final currentstate = (state as ExploreHaveLocationsState);
        emit(
          currentstate.copyWith(
            selectedShop: currentstate.selectedShop?.copyWith(state: true),
          ),
        );
      },
    );
  }
}
