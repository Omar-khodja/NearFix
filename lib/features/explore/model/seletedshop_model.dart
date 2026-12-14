import 'package:fixnear/core/models/shop_model.dart';

class SeletedShopModel {
  new({required this.duration, required this.distence, required this.shop});
  final ShopModel shop;
  final String duration;
  final String distence;
  SeletedShopModel copyWith({ShopModel? shop, String? distence, String? time}) {
    return SeletedShopModel(
      shop: shop ?? this.shop,
      distence: distence ?? this.distence,
      duration: time ?? duration,
    );
  }
}
