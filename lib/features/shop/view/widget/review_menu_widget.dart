import 'package:fixnear/core/widget/custom_expanded_tile.dart';
import 'package:fixnear/core/widget/custom_list_tile_card.dart';
import 'package:fixnear/features/shop/model/service_menu_model.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ReviewMenuWidget extends StatelessWidget {
  const ReviewMenuWidget({super.key, required this.menu});

  final List<ServiceMenuModel> menu;

  static const Map<String, IconData> iconsMenu = {
    "screen": Icons.phone_android,
    "battery": Icons.battery_charging_full,
    "chargingPort": Icons.usb,
    "camera": Icons.camera_alt_rounded,
    "audio": Icons.multitrack_audio_rounded,
    "waterDamage": Icons.water_drop_outlined,
    "software": Icons.device_unknown_sharp,
  };

  @override
  Widget build(BuildContext context) {
    if (menu.isEmpty) {
      return Center(child: Text(AppLocalizations.of(context)!.noShopMenu));
    }

    return Column(
      children: [
        for (final category in ServiceMenuCategory.values)
          if (menu.any((item) => item.category == category))
            CustomExpandedTile(
              backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
              collapsedBackgroundColor: Theme.of(context)
                  .colorScheme
                  .surfaceContainer,
              title: category.localizedLabel(context),
              leadingIcon: iconsMenu[category.name],
              children: menu
                  .where((item) => item.category == category)
                  .map(
                    (item) => CustomListTileCard(
                      backgroundColor: Theme.of(context).colorScheme.surface,
                      title: item.modelName,
                      subtitle: '${item.price} ${AppLocalizations.of(context)!.da}',
                      subtitileColor: Theme.of(context).colorScheme.primary,
                    ),
                  )
                  .toList(),
            ),
      ],
    );
  }
}
