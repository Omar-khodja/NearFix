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
      category: json["Category"],
      modelName: json["ModelName"],
      price: json["Proce"],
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
        return 'Screen';
      case ServiceMenuCategory.battery:
        return 'Battery';
      case ServiceMenuCategory.chargingPort:
        return 'Charging Port';
      case ServiceMenuCategory.camera:
        return 'Camera';
      case ServiceMenuCategory.audio:
        return 'Audio';
      case ServiceMenuCategory.waterDamage:
        return 'Water Damage';
      case ServiceMenuCategory.software:
        return 'Software';
    }
  }
}
