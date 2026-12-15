import 'package:fixnear/core/widget/app_snackbar.dart';
import 'package:fixnear/core/widget/custom_edite_text.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/core/widget/custom_listtail_card.dart';
import 'package:fixnear/core/widget/section_title_widget.dart';
import 'package:fixnear/features/shope/controler/Menu_cubit/menu_cubit.dart';
import 'package:fixnear/features/shope/controler/shop_cubit/shop_cubit.dart';
import 'package:fixnear/features/shope/model/service_menu_model.dart';
import 'package:fixnear/features/shope/view/Screen/edit_shop_info.dart';
import 'package:fixnear/features/shope/view/widget/shop_menu_widget.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixnear/core/widget/shope_card_info.dart';

import 'package:pie_menu/pie_menu.dart';
import 'package:skeletonizer/skeletonizer.dart';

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

  @override
  void dispose() {
    _modelNameController.dispose();
    _priceController.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<MenuCubit>().featchMenu();
    context.read<ShopCubit>().featchShop();
  }

  String? modelNAmeValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppLocalizations.of(context)!.modelNameIsRequired;
    }

    return null;
  }

  String? priceValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppLocalizations.of(context)!.priceIsRequired;
    }

    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (selectedCategory == null) return;
      context.read<MenuCubit>().addItemToMenu(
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
      sheetAnimationStyle: const AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 300),
      ),
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      builder: (context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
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
                  AppLocalizations.of(context)!.addItemToMenu,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),

                CustomEditeText(
                  conteoller: _modelNameController,
                  text: AppLocalizations.of(context)!.modelName,
                  icon: Icons.phone_android,
                  validator: (value) => modelNAmeValidator(value),
                ),
                const SizedBox(height: 8),
                CustomEditeText(
                  conteoller: _priceController,
                  text: AppLocalizations.of(context)!.price,
                  icon: Icons.attach_money_outlined,
                  validator: (value) => priceValidator(value),
                  textInputType: .number,
                ),
                const SizedBox(height: 8),

                DropdownButtonFormField<ServiceMenuCategory>(
                  initialValue: selectedCategory,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.category,
                  ),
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
                  validator: (value) => value == null
                      ? AppLocalizations.of(context)!.pleaseSelectACategory
                      : null,
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  onPressed: _submit,
                  text: AppLocalizations.of(context)!.add,
                  tailingicon: Icons.add,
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
    return PieCanvas(
      theme: PieTheme(
        buttonTheme: PieButtonTheme(
          backgroundColor: Theme.of(context).colorScheme.primary,
          iconColor: Theme.of(context).colorScheme.onPrimary,
        ),
        pointerColor: Theme.of(context).colorScheme.primary,
        overlayColor: Colors.black54,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                color: Theme.of(context).colorScheme.surfaceContainer,
              ),
              child: BlocConsumer<ShopCubit, ShopState>(
                listener: (context, state) {
                  if (state is ShopData && state.errorMessage != null) {
                    AppSnackbar.showError(context, state.errorMessage!);
                  }
                  if (state is ShopError) {
                    AppSnackbar.showError(context, state.errorMessage);
                  }
                },
                builder: (context, state) {
                  if (state is ShopData) {
                    return Column(
                      children: [
                        ShopeCardInfo(
                          name: state.shop.shopName,
                          subtitle: state.shop.shoptype,
                          profileImage: state.shop.imageUrl,
                          rating: state.shop.ratingStars,
                          verified: state.shop.voteNumber,
                        ),
                        const SizedBox(height: 8),
                        CustomListtailCard(
                          leadingIcon: Icons.location_on_outlined,
                          title: AppLocalizations.of(context)!.shopAddress,
                          subtitle: state.shop.address,
                          smalTitle: true,
                        ),
                        const SizedBox(height: 8),
                        CustomListtailCard(
                          leadingIcon: Icons.phone_outlined,
                          title: AppLocalizations.of(context)!.phoneNumber,
                          subtitle: state.shop.phoneNumber,
                          smalTitle: true,
                        ),
                        const SizedBox(height: 8),

                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.circle,
                                color: state.shop.isOpen
                                    ? Theme.of(context).colorScheme.primary
                                    : Colors.red,
                                size: 18,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                state.shop.isOpen ? "Open" : "Close",
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              const Spacer(),
                              Switch(
                                value: state.shop.isOpen,
                                onChanged: (value) {
                                  context.read<ShopCubit>().openOrClose(value);
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        SecondaryButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    EditShopInfo(shop: state.shop),
                              ),
                            );
                          },
                          tailingicon: Icons.edit_outlined,
                          text: AppLocalizations.of(context)!.editShop,
                          borderColor: Colors.transparent,
                        ),
                      ],
                    );
                  }
                  if (state is ShopLoading) {
                    return const Skeletonizer(
                      child: Column(
                        children: [
                          ShopeCardInfo(
                            name: "test",
                            subtitle: "test",
                            profileImage: null,
                            rating: 1,
                            verified: 1,
                          ),
                          SizedBox(height: 8),
                          CustomListtailCard(
                            leadingIcon: Icons.location_on,
                            title: "test",
                          ),
                        ],
                      ),
                    );
                  }
                  return const Center(child: Text("data"));
                },
              ),
            ),
            const SizedBox(height: 12),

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
            const ShopMenuWidget(),
            const SizedBox(height: 8),
            Center(
              child: SecondaryButton(
                onPressed: () {
                  showAddItemDialog(context);
                },
                textColor: Theme.of(context).colorScheme.onSurface,
                leadingiconColor: Theme.of(context).colorScheme.onSurface,
                leadingicon: Icons.add,
                text: "Add Service",
                backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
                borderColor: Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
