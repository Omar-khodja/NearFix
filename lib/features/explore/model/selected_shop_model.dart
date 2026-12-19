import 'package:fixnear/core/models/shop_model.dart';

class SelectedShopModel {
  const SelectedShopModel({
    required this.duration,
    required this.distance,
    required this.shop,
  });
  final ShopModel shop;
  final String duration;
  final String distance;
  SelectedShopModel copyWith({
    ShopModel? shop,
    String? distance,
    String? time,
  }) {
    return SelectedShopModel(
      shop: shop ?? this.shop,
      distance: distance ?? this.distance,
      duration: time ?? duration,
    );
  }
}
