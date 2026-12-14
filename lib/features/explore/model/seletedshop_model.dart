import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/explore/model/routeInfo_model.dart';

class SeletedShopModel {
  new({required this.routeInfo, required this.shop});
  final ShopModel shop;
  final RouteInfoModel routeInfo;
  SeletedShopModel copyWith({ShopModel? shop, RouteInfoModel? routeInfo}) {
    return SeletedShopModel(
      shop: shop ?? this.shop,
      routeInfo: routeInfo ?? this.routeInfo,
    );
  }
}
