import 'package:fixnear/core/widget/app_snackbar.dart';
import 'package:fixnear/core/widget/custom_edit_text.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/core/widget/custom_list_tile_card.dart';
import 'package:fixnear/core/widget/section_title_widget.dart';
import 'package:fixnear/features/shop/controller/menu_cubit/menu_cubit.dart';
import 'package:fixnear/features/shop/controller/shop_cubit/shop_cubit.dart';
import 'package:fixnear/features/shop/model/service_menu_model.dart';
import 'package:fixnear/features/shop/view/screen/edit_shop_info.dart';
import 'package:fixnear/features/shop/view/widget/shop_menu_widget.dart';
import 'package:fixnear/features/shop/view/widget/shop_photos_widget.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixnear/core/widget/shop_card_info.dart';

import 'package:pie_menu/pie_menu.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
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
    context.read<MenuCubit>().fetchMenu();
    context.read<ShopCubit>().fetchShop();
  }

  String? modelNameValidator(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.modelNameIsRequired;
    }

    return null;
  }

  String? priceValidator(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.priceIsRequired;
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

  Future<void> showAddItemDialog(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    await showModalBottomSheet(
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

                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.add_business_outlined,
                        size: 30,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      l10n.addItemToMenu,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),

                    const SizedBox(height: 6),

                    Text(
                      l10n.addARepairServiceorDeviceModel,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 32),

                    // Model
                    CustomEditText(
                      controller: _modelNameController,
                      text: l10n.modelName,
                      icon: Icons.phone_android,
                      validator: (value) => modelNameValidator(value, l10n),
                    ),

                    const SizedBox(height: 16),

                    // Price
                    CustomEditText(
                      controller: _priceController,
                      text: l10n.price,
                      icon: Icons.payments_outlined,
                      validator: (value) => priceValidator(value, l10n),
                      textInputType: TextInputType.number,
                    ),

                    const SizedBox(height: 16),

                    // Category
                    DropdownButtonFormField<ServiceMenuCategory>(
                      initialValue: selectedCategory,
                      decoration: InputDecoration(
                        labelText: l10n.category,
                        prefixIcon: const Icon(Icons.category_outlined),
                        filled: true,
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
                      validator: (value) =>
                          value == null ? l10n.pleaseSelectACategory : null,
                    ),

                    const SizedBox(height: 32),

                    // Save
                    SizedBox(
                      width: double.infinity,
                      child: PrimaryButton(
                        onPressed: _submit,
                        text: l10n.add,
                        trailingicon: Icons.add,
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: SecondaryButton(
                        borderColor: Colors.transparent,
                        onPressed: () => Navigator.of(context).pop(),
                        text: l10n.cancel,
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
    final l10n = AppLocalizations.of(context)!;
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
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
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
                        ShopCardInfo(
                          name: state.shop.shopName,
                          subtitle: state.shop.shopType,
                          profileImage: state.shop.imageUrl,
                          rating: state.shop.ratingStars,
                          verified: state.shop.voteNumber,
                        ),
                        const SizedBox(height: 8),
                        CustomListTileCard(
                          leadingIcon: Icons.location_on_outlined,
                          title: l10n.shopAddress,
                          subtitle: state.shop.address,
                          smalTitle: true,
                        ),
                        const SizedBox(height: 8),
                        CustomListTileCard(
                          leadingIcon: Icons.phone_outlined,
                          title: l10n.phoneNumber,
                          subtitle: state.shop.phoneNumber,
                          smalTitle: true,
                        ),
                        const SizedBox(height: 8),
                        if (state.shop.shopImages != null &&
                            state.shop.shopImages!.isNotEmpty)
                        ShopPhotosWidget(images: state.shop.shopImages ?? []),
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
                                state.shop.isOpen ? l10n.open : l10n.close,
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
                            final shopCubit = context.read<ShopCubit>();

                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: shopCubit,
                                  child: EditShopInfo(shop: state.shop),
                                ),
                              ),
                            );
                          },
                          trailingicon: Icons.edit_outlined,
                          text: l10n.editShop,
                          borderColor: Colors.transparent,
                        ),
                      ],
                    );
                  }
                  if (state is ShopLoading) {
                    return const Skeletonizer(
                      child: Column(
                        children: [
                          ShopCardInfo(
                            name: "test",
                            subtitle: "test",
                            profileImage: null,
                            rating: 1,
                            verified: 1,
                          ),
                          SizedBox(height: 8),
                          CustomListTileCard(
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
                SectionTitleWidget(title: l10n.serviceMenu),
                const Expanded(child: Divider(thickness: 0.5)),
              ],
            ),
            const SizedBox(height: 8),
            const ShopMenuWidget(),
            const SizedBox(height: 8),
            Center(
              child: SecondaryButton(
                onPressed: () {
                  showAddItemDialog(context, l10n);
                },
                textColor: Theme.of(context).colorScheme.onSurface,
                leadingIconColor: Theme.of(context).colorScheme.onSurface,
                leadingIcon: Icons.add,
                text: l10n.addService
            ,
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
