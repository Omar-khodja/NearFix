import 'package:equatable/equatable.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

class ServiceMenuModel extends Equatable {
  const new({
    this.id,
    required this.category,
    required this.modelName,
    required this.price,
  });
  final String? id;
  final String modelName;
  final double price;
  final ServiceMenuCategory category;

  @override
  List<Object?> get props => [modelName, category, price];
  factory ServiceMenuModel.fromJson(Map<String, dynamic> json, String id) {
    return ServiceMenuModel(
      id: id,
      category: ServiceMenuCategoryExtension.fromString(json["Category"]),
      modelName: json["ModelName"],
      price: json["Price"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "Category": category,
      "ModelName": modelName,
      "Price": price,
    };
  }

  ServiceMenuModel copyWith({
    String? id,
    String? modelName,
    double? price,
    ServiceMenuCategory? category,
  }) {
    return ServiceMenuModel(
      id: id ?? this.id,
      category: category ?? this.category,
      modelName: modelName ?? this.modelName,
      price: price ?? this.price,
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

  String localizedLabel(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    switch (this) {
      case ServiceMenuCategory.screen:
        return l10n.screen;
      case ServiceMenuCategory.battery:
        return l10n.battery;
      case ServiceMenuCategory.chargingPort:
        return l10n.chargingPort;
      case ServiceMenuCategory.camera:
        return l10n.camera;
      case ServiceMenuCategory.audio:
        return l10n.audio;
      case ServiceMenuCategory.waterDamage:
        return l10n.waterDamage;
      case ServiceMenuCategory.software:
        return l10n.software;
    }
  }

  static ServiceMenuCategory fromString(String value) {
    return ServiceMenuCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ServiceMenuCategory.screen,
    );
  }
}
