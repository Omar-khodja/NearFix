import 'package:fixnear/core/widget/custom_edite_text.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/profile/view/widget/custom_expended_tail.dart';
import 'package:fixnear/features/profile/view/widget/custom_listtail_card.dart';
import 'package:fixnear/features/profile/view/widget/section_title_widget.dart';
import 'package:fixnear/features/shope/controler/cubit/service_menu_cubit.dart';
import 'package:fixnear/features/shope/model/service_menu_model.dart';
import 'package:fixnear/features/shope/view/widget/shope_card_info.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShopeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ShopeScreen> createState() => _ShopeScreenState();
}

class _ShopeScreenState extends State<ShopeScreen> {
  final TextEditingController _modelNameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  ServiceMenuCategory? selectedCategory;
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
  void dispose() {
    _modelNameController.dispose();
    _priceController.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<ServiceMenuCubit>().featchMenu();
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

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (selectedCategory == null) return;
      context.read<ServiceMenuCubit>().addItemToMenu(
        ServiceMenuModel(
          category: selectedCategory!,
          modelName: _modelNameController.text,
          price: double.parse(_priceController.text),
        ),
      );
      _modelNameController.clear();
      _priceController.clear();
      Navigator.of(context).pop();
    }
  }

  Future<void> showAddItemDialog(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      builder: (context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text(
                "Add Item To Menu",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),

              CustomEditeText(
                conteoller: _modelNameController,
                text: "Model Name",
                icon: Icons.phone_android,
                validator: (value) => modelNAmeValidator(value),
              ),
              const SizedBox(height: 8),
              CustomEditeText(
                conteoller: _priceController,
                text: "Price",
                icon: Icons.attach_money_outlined,
                validator: (value) => priceValidator(value),
                textInputType: .number,
              ),
              const SizedBox(height: 8),

              DropdownButtonFormField<ServiceMenuCategory>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(labelText: 'Category'),
                items: ServiceMenuCategory.values.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category.label),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategory = value;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select a category" : null,
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                onPressed: _submit,
                text: "Add Item",
                tailingicon: Icons.add,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              color: Theme.of(context).colorScheme.surfaceContainer,
            ),
            child: const Column(
              children: [
                ShopeCardInfo(
                  name: "Omar Khodja",
                  subtitle: "Shope",
                  profileImage: null,
                ),
                SizedBox(height: 8),
                CustomListtailCard(
                  leadingIcon: Icons.location_on,
                  title: "Msilla ",
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SecondaryButton(
                  onPressed: () {},
                  text: AppLocalizations.of(context)!.sendMessage,
                  textColor: Colors.white,
                  borderColor: Colors.white,
                  leadingicon: Icons.chat_bubble_outline,
                  leadingiconColor: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: PrimaryButton(
                  onPressed: () {},
                  text: AppLocalizations.of(context)!.callProvider,
                  leadingicon: Icons.phone,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Expanded(child: Divider(thickness: 0.5)),
              SectionTitleWidget(
                title: AppLocalizations.of(context)!.serviceMenu,
              ),
              const Expanded(child: Divider(thickness: 0.5)),
            ],
          ),
          const SizedBox(height: 8),
          BlocConsumer<ServiceMenuCubit, ServiceMenuState>(
            listener: (context, state) {
              if (state is ServiceMenuData) {
                if (state.errorMessage != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
                }
              }
              if (state is ServiceMenuError) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.error)));
              }
            },
            builder: (context, state) {
              if (state is ServiceMenuLoading) {
                return Column(
                  children: List.generate(
                    3,
                    (index) => const CustomExpendedTail(
                      title: "loding",
                      leadingIcon: Icons.abc,
                      children: [],
                    ),
                  ),
                );
              }
              if (state is ServiceMenuData) {
                return Column(
                  children: [
                    for (final category in ServiceMenuCategory.values)
                      if (state.menu.any(
                        (element) => element.category == category,
                      ))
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
                                (item) => CustomListtailCard(
                                  
                                  title: item.modelName,
                                  subtitle: '${item.price} DA',
                                  subtitileColor: Theme.of(context)
                                      .colorScheme
                                      .primary,
                                  
                                ),
                              )
                              .toList(),
                        ),
                  ],
                );
              }
              return const Text(
                "You don't have menu yet! Click add button to add your menu",
              );
            },
          ),
          const SizedBox(height: 8),
          Center(
            child: IconButton(
              onPressed: () {
                showAddItemDialog(context);
              },
              icon: const Icon(Icons.add, size: 40),
              constraints: const BoxConstraints(),
              style: IconButton.styleFrom(
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: const EdgeInsets.all(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
