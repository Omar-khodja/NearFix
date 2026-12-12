import 'package:fixnear/core/widget/app_snackbar.dart';
import 'package:fixnear/core/widget/custom_edite_text.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/profile/view/widget/custom_expended_tail.dart';
import 'package:fixnear/features/profile/view/widget/custom_listtail_card.dart';
import 'package:fixnear/features/shope/controler/serviceMenu_cubit/service_menu_cubit.dart';
import 'package:fixnear/features/shope/model/service_menu_model.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pie_menu/pie_menu.dart';

class ShopMenuWidget extends StatefulWidget {
  const new({super.key});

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

  void editeItem() {}

  void deleteItem(BuildContext context, String id) async {
    await context.read<ServiceMenuCubit>().deleteItem(id);
  }

  void _submit(ServiceMenuModel item) {
    if (_formKey.currentState!.validate()) {
      context.read<ServiceMenuCubit>().editItem(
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

  String? modelNAmeValidator(String? value) {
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
    final String category = item.category.label;
    showBottomSheet(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      sheetAnimationStyle: const AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 300),
      ),
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView  (
            child: Column(
              mainAxisSize: .min,
              children: [
                Container(
                  width: 150,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                const SizedBox(height: 12),
            
                Text(
                  AppLocalizations.of(context)!.edit,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                CustomEditeText(
                  conteoller: _modelNameController,
                  text: AppLocalizations.of(context)!.modelName,
                  icon: Icons.phone_android,
                  validator: (value) => modelNAmeValidator(value),
                ),
                const SizedBox(height: 12),
                CustomEditeText(
                  conteoller: _priceController,
                  text: AppLocalizations.of(context)!.modelName,
                  icon: Icons.attach_money_outlined,
                  validator: (value) => priceValidator(value),
                ),
                const SizedBox(height: 12),
            
                TextFormField(
                  initialValue: category,
                  readOnly: true,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Theme.of(context).colorScheme.surface
                        .withValues(alpha: 0.8),
                    labelText: AppLocalizations.of(context)!.category,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppLocalizations.of(context)!.shopNameRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  onPressed: () => _submit(item),
                  text: AppLocalizations.of(context)!.saveChanges,
                ),
                const SizedBox(height: 12),
                SecondaryButton(
                  borderColor: Colors.transparent,
                  onPressed: () => Navigator.of(context).pop(),
            
                  text: AppLocalizations.of(context)!.cancel,
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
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
                                onSelect: () => editItem(context, item),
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
