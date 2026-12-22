import 'package:fixnear/core/models/shop_model.dart';

class SelectedShopModel {
  const SelectedShopModel({
    required this.duration,
    required this.distance,
    required this.shop,
    this.state = false,
  });
  final ShopModel shop;
  final String duration;
  final String distance;
  final bool state;
  SelectedShopModel copyWith({
    ShopModel? shop,
    String? distance,
    String? time,
    bool? state,
  }) {
    return SelectedShopModel(
      state: state ?? this.state,
      shop: shop ?? this.shop,
      distance: distance ?? this.distance,
      duration: time ?? duration,
    );
  }
}
