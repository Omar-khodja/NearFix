import 'package:equatable/equatable.dart';
import 'package:fixnear/core/models/shop_model.dart';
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
  const ExploreHaveLocationsState({required this.currentLocation,this.shops});
  final Position currentLocation;
  final List<ShopModel>? shops;
  @override
  List<Object?> get props => [currentLocation];
}

class ExploreErrorState extends ExploreCubitState {
  const ExploreErrorState({required this.errorMessage});
  final String errorMessage;
  @override
  List<Object?> get props => [errorMessage];
}
