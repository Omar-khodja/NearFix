import 'package:equatable/equatable.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/explore/model/selected_shop_model.dart';
import 'package:geolocator/geolocator.dart';

sealed class ExploreCubitState extends Equatable {
  const ExploreCubitState();
}

class ExploreInitial extends ExploreCubitState {
  const ExploreInitial();
  @override
  List<Object?> get props => [];
}

class ExploreHaveLocationsState extends ExploreCubitState {
  final Position currentLocation;
  final List<ShopModel>? shops;
  final SelectedShopModel? selectedShop;

  const ExploreHaveLocationsState({
    required this.currentLocation,
    this.shops,
    this.selectedShop,
  });

  ExploreHaveLocationsState copyWith({
    Position? currentLocation,
    List<ShopModel>? shops,
    SelectedShopModel? selectedShop,
  }) {
    return ExploreHaveLocationsState(
      currentLocation: currentLocation ?? this.currentLocation,
      shops: shops ?? this.shops,
      selectedShop: selectedShop ?? this.selectedShop,
    );
  }

  @override
  List<Object?> get props => [currentLocation, shops, selectedShop];
}

class ExploreErrorState extends ExploreCubitState {
  const ExploreErrorState({required this.errorMessage});
  final String errorMessage;
  @override
  List<Object?> get props => [errorMessage];
}
