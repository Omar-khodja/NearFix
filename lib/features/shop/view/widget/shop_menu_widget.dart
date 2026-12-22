import 'package:fixnear/core/widget/app_snackbar.dart';
import 'package:fixnear/core/widget/custom_edit_text.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/core/widget/custom_expanded_tile.dart';
import 'package:fixnear/core/widget/custom_list_tile_card.dart';
import 'package:fixnear/features/shop/controller/menu_cubit/menu_cubit.dart';
import 'package:fixnear/features/shop/model/service_menu_model.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pie_menu/pie_menu.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ShopMenuWidget extends StatefulWidget {
  const ShopMenuWidget({super.key});

  @override
  State<ShopMenuWidget> createState() => _ShopMenuWidgetState();
}

class _ShopMenuWidgetState extends State<ShopMenuWidget> {
  static const Map<String, IconData> iconsMenu = {
    "screen": Icons.phone_android,
    "battery": Icons.battery_charging_full,
    "chargingPort": Icons.usb,
    "camera": Icons.camera_alt_rounded,
    "audio": Icons.multitrack_audio_rounded,
    "waterDamage": Icons.water_drop_outlined,
    "software": Icons.device_unknown_sharp,
  };
  final TextEditingController _modelNameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    _modelNameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void deleteItem(BuildContext context, String id) async {
    await context.read<MenuCubit>().deleteItem(id);
  }

  void _submit(ServiceMenuModel item) {
    if (_formKey.currentState!.validate()) {
      context.read<MenuCubit>().editItem(
        item.copyWith(
          modelName: _modelNameController.text,
          price: double.tryParse(_priceController.text),
        ),
      );
      _modelNameController.clear();
      _priceController.clear();
      Navigator.of(context).pop();
    }
  }

  String? modelNameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Model Name is required';
    }

    return null;
  }

  String? priceValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Price is required';
    }

    return null;
  }

  void editItem(BuildContext context, ServiceMenuModel item) {
    _modelNameController.text = item.modelName;
    _priceController.text = item.price.toString();

    final String category = item.category.localizedLabel(context);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      sheetAnimationStyle: const AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 300),
      ),
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 12,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Handle
                    Container(
                      width: 48,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.outline
                            .withValues(alpha: .3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Header Icon
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.edit_outlined,
                        size: 30,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      AppLocalizations.of(context)!.edit,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),

                    const SizedBox(height: 6),

                    Text(
                      AppLocalizations.of(context)!
                          .addARepairServiceorDeviceModel,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 32),

                    // Model Name
                    CustomEditText(
                      controller: _modelNameController,
                      text: AppLocalizations.of(context)!.modelName,
                      icon: Icons.phone_android,
                      validator: (value) => modelNameValidator(value),
                    ),

                    const SizedBox(height: 16),

                    // Price
                    CustomEditText(
                      controller: _priceController,
                      text: AppLocalizations.of(context)!.price,
                      icon: Icons.payments_outlined,
                      textInputType: TextInputType.number,
                      validator: (value) => priceValidator(value),
                    ),

                    const SizedBox(height: 16),

                    // Category
                    TextFormField(
                      initialValue: category,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.category,
                        prefixIcon: const Icon(Icons.category_outlined),
                        filled: true,
                        fillColor: Theme.of(context).colorScheme.surface,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Save Button
                    SizedBox(
                      width: double.infinity,
                      child: PrimaryButton(
                        onPressed: () => _submit(item),
                        text: AppLocalizations.of(context)!.saveChanges,
                        trailingicon: Icons.check,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Cancel Button
                    SizedBox(
                      width: double.infinity,
                      child: SecondaryButton(
                        borderColor: Colors.transparent,
                        onPressed: () => Navigator.of(context).pop(),
                        text: AppLocalizations.of(context)!.cancel,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MenuCubit, MenuState>(
      listener: (context, state) {
        if (state is MenuError) {
          AppSnackbar.showError(context, state.error);
        }
      },
      builder: (context, state) {
        if (state is MenuLoading) {
          return Skeletonizer(
            child: Column(
              children: List.generate(
                3,
                (index) => CustomExpandedTile(
                  title: AppLocalizations.of(context)!.loadingMessage,
                  leadingIcon: Icons.abc,
                  children: const [],
                ),
              ),
            ),
          );
        }
        if (state is MenuData) {
          return Column(
            children: [
              for (final category in ServiceMenuCategory.values)
                if (state.menu.any((element) => element.category == category))
                  CustomExpandedTile(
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
                                onSelect: () => editItem(context, item),
                                child: const Icon(Icons.edit),
                              ),
                              PieAction(
                                tooltip: const Text("Delete"),
                                onSelect: () => deleteItem(context, item.id!),
                                child: const Icon(Icons.delete),
                              ),
                            ],
                            child: CustomListTileCard(
                              backgroundColor: Theme.of(context)
                                  .colorScheme
                                  .surface,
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
