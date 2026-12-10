import 'package:fixnear/core/widget/app_snackbar.dart';
import 'package:fixnear/features/profile/view/widget/custom_expended_tail.dart';
import 'package:fixnear/features/profile/view/widget/custom_listtail_card.dart';
import 'package:fixnear/features/shope/controler/serviceMenu_cubit/service_menu_cubit.dart';
import 'package:fixnear/features/shope/model/service_menu_model.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pie_menu/pie_menu.dart';

class ShopMenuWidget extends StatelessWidget {
  const new({super.key});
  static const Map<String, IconData> iconsMenu = {
    "screen": Icons.phone_android,
    "battery": Icons.battery_charging_full,
    "chargingPort": Icons.usb,
    "camera": Icons.camera_alt_rounded,
    "audio": Icons.multitrack_audio_rounded,
    "waterDamage": Icons.water_drop_outlined,
    "software": Icons.device_unknown_sharp,
  };
  void editeItem() {}
  void deleteItem(BuildContext context, String id) async {
    await context.read<ServiceMenuCubit>().deleteItem(id);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ServiceMenuCubit, ServiceMenuState>(
      listener: (context, state) {
        if (state is ServiceMenuData) {
          if (state.errorMessage != null) {
            AppSnackbar.showError(context, state.errorMessage!);
          }
        }
        if (state is ServiceMenuError) {
          AppSnackbar.showError(context, state.error);
        }
      },
      builder: (context, state) {
        if (state is ServiceMenuLoading) {
          return Column(
            children: List.generate(
              3,
              (index) => CustomExpendedTail(
                title: AppLocalizations.of(context)!.loadingMessage,
                leadingIcon: Icons.abc,
                children: const [],
              ),
            ),
          );
        }
        if (state is ServiceMenuData) {
          return Column(
            children: [
              for (final category in ServiceMenuCategory.values)
                if (state.menu.any((element) => element.category == category))
                  CustomExpendedTail(
                    backgroundColor: Theme.of(context)
                        .colorScheme
                        .surfaceContainer,
                    collapsedBackgroundColor: Theme.of(context)
                        .colorScheme
                        .surfaceContainer,
                    title: category.localizedLabel(context),
                    leadingIcon: iconsMenu[category.name],
                    children: state.menu
                        .where((item) => item.category == category)
                        .map(
                          (item) => PieMenu(
                            onToggle: (menuOpen) {
                              if (menuOpen) {
                                HapticFeedback.mediumImpact();
                              }
                            },
                            actions: [
                              PieAction(
                                tooltip: const Text("Edit"),
                                onSelect: () {},
                                child: const Icon(Icons.edit),
                              ),
                              PieAction(
                                tooltip: const Text("Delete"),
                                onSelect: () => deleteItem(context, item.id!),
                                child: const Icon(Icons.delete),
                              ),
                            ],
                            child: CustomListtailCard(
                              title: item.modelName,
                              subtitle: '${item.price} DA',
                              subtitileColor: Theme.of(context)
                                  .colorScheme
                                  .primary,
                            ),
                          ),
                        )
                        .toList(),
                  ),
            ],
          );
        }
        return Text(AppLocalizations.of(context)!.noShopMenu);
      },
    );
  }
}
