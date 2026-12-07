import 'package:equatable/equatable.dart';

class ServiceMenuModel extends Equatable {
  const new({
    required this.category,
    required this.modelName,
    required this.price,
  });
  final String modelName;
  final double price;
  final ServiceMenuCategory category;

  @override
  List<Object?> get props => [modelName, category, price];
  factory ServiceMenuModel.fromJson(Map<String, dynamic> json) {
    return ServiceMenuModel(
      category: ServiceMenuCategoryExtension.fromString(json["Category"]),
      modelName: json["ModelName"],
      price: json["Price"],
    );
  }
}

enum ServiceMenuCategory {
  screen,
  battery,
  chargingPort,
  camera,
  audio,
  waterDamage,
  software,
}



extension ServiceMenuCategoryExtension on ServiceMenuCategory {
  String get label {
    switch (this) {
      case ServiceMenuCategory.screen:
        return 'screen';
      case ServiceMenuCategory.battery:
        return 'battery';
      case ServiceMenuCategory.chargingPort:
        return 'chargingPort';
      case ServiceMenuCategory.camera:
        return 'camera';
      case ServiceMenuCategory.audio:
        return 'audio';
      case ServiceMenuCategory.waterDamage:
        return 'waterDamage';
      case ServiceMenuCategory.software:
        return 'software';
    }
  }

  static ServiceMenuCategory fromString(String value) {
    return ServiceMenuCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ServiceMenuCategory.screen,
    );
  }
}
