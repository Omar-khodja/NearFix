part of 'shop_cubit.dart';

sealed class ShopState extends Equatable {
  const ShopState();

  @override
  List<Object> get props => [];
}

final class ShopInitial extends ShopState {}

final class ShopLoading extends ShopState {}

final class ShopData extends ShopState {
  const ShopData({required this.shop, this.errorMessage});
  final String? errorMessage;
  final ShopModel shop;
  @override
  List<Object> get props => [shop];
}

final class ShopError extends ShopState {
  const ShopError(this.errorMessage);
  final String errorMessage;
}
