import 'dart:io';

import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/shop/controller/shop_cubit/shop_cubit.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditShopInfo extends StatefulWidget {
  const EditShopInfo({super.key, required this.shop});
  final ShopModel shop;

  @override
  State<EditShopInfo> createState() => _EditShopInfoState();
}

class _EditShopInfoState extends State<EditShopInfo> {
  final _formKey = GlobalKey<FormState>();

  final _shopNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _imageFile = ValueNotifier<File?>(null);
  final _multibleImageFile = ValueNotifier<List<File>>([]);
  String? _shopType;
  final _address = ValueNotifier<Map<String, dynamic>?>(null);
  bool isloading = false;

  @override
  void initState() {
    super.initState();
    _shopType = widget.shop.shopType;
    _shopNameController.text = widget.shop.shopName;
    _phoneController.text = widget.shop.phoneNumber;
    _address.value = {"cityName": widget.shop.address};
  }

  @override
  void dispose() {
    super.dispose();
    _shopNameController.dispose();
    _phoneController.dispose();
  }

  void saveChanges() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isloading = true;
      });
      await context.read<ShopCubit>().saveChanges(
        shop: widget.shop.copyWith(
          shopType: _shopType,
          shopName: _shopNameController.text,
          phoneNumber: _phoneController.text,
          address: _address.value?["cityName"] as String,
          latitude: _address.value?["latitude"] as double?,
          longitude: _address.value?["longitude"] as double?,
        ),
        shopImage: _imageFile.value,
        shopImages: _multibleImageFile.value,
      );
      setState(() {
        isloading = false;
      });
      if (!mounted) return null;
      Navigator.of(context).pop();
    }
  }

  void pickImage() async {
    final image = await context.read<ShopCubit>().pickeImag();
    if (image != null) {
      _imageFile.value = image;
    }
  }

  Future<void> pickMultiImage() async {
    final picked = await context.read<ShopCubit>().pickMultiImage();
    if (!mounted || picked == null) return;
    _multibleImageFile.value = [
      ...picked,
      ..._multibleImageFile.value,
    ].take(3).toList();
  }

  void getCurrentAdress() async {
    final currentaddress = await context.read<ShopCubit>().getAddress();

    _address.value = currentaddress;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.editShop), centerTitle: true),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: PrimaryButton(onPressed: saveChanges, text: l10n.saveChanges),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // HEADER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        ValueListenableBuilder<File?>(
                          valueListenable: _imageFile,
                          builder: (context, image, _) => GestureDetector(
                            onTap: pickImage,
                            child: Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                CircleAvatar(
                                  radius: 60,
                                  backgroundColor: Theme.of(context)
                                      .colorScheme
                                      .surface,
                                  backgroundImage: image == null
                                      ? (widget.shop.imageUrl != null &&
                                                widget.shop.imageUrl!
                                                    .trim()
                                                    .isNotEmpty)
                                            ? NetworkImage(
                                                widget.shop.imageUrl!,
                                              )
                                            : null
                                      : FileImage(image),
                                  child:
                                      (widget.shop.imageUrl == null ||
                                              widget.shop.imageUrl!
                                                  .trim()
                                                  .isEmpty) &&
                                          image == null
                                      ? Icon(
                                          Icons.store,
                                          size: 48,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                        )
                                      : null,
                                ),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _shopNameController.text,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _shopType == "Shop" ? l10n.shop : l10n.mobileRepair,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        ValueListenableBuilder<List<File>>(
                          valueListenable: _multibleImageFile,
                          builder: (context, images, _) {
                            if (images.isEmpty) return const SizedBox.shrink();

                            return SizedBox(
                              height: 200,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: images.length,
                                itemBuilder: (context, index) => Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: Image.file(
                                    images[index],
                                    width: 150,
                                    height: 200,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 8),
                        SecondaryButton(
                          onPressed: pickMultiImage,
                          leadingIcon: Icons.add_a_photo_outlined,
                          text: l10n.addPhotoOfTheShop,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.basicInformation,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 20),

                        TextFormField(
                          controller: _shopNameController,
                          decoration: InputDecoration(
                            labelText: l10n.shopName,
                            prefixIcon: const Icon(Icons.storefront_outlined),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return l10n.shopNameRequired;
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        DropdownButtonFormField<String>(
                          initialValue: _shopType,
                          decoration: InputDecoration(
                            labelText: l10n.shopType,
                            prefixIcon: const Icon(Icons.category_outlined),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'Mobile',
                              child: Text(l10n.mobileRepair),
                            ),
                            DropdownMenuItem(
                              value: 'Shop',
                              child: Text(l10n.generalShop),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _shopType = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // CONTACT CARD
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.contact,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 20),

                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            labelText: l10n.phoneNumber,
                            prefixIcon: const Icon(Icons.phone_outlined),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return l10n.phoneNumberRequired;
                            }

                            if (value.length != 10) {
                              return l10n.invalidPhoneNumber;
                            }

                            return null;
                          },
                        ),
                      ],
                    ),
                  ),

                  if (_shopType == "Shop") ...[
                    const SizedBox(height: 16),

                    // LOCATION CARD
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.shopAddress,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),

                          const SizedBox(height: 16),

                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surface,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _address.value?["cityName"] ??
                                        "Unknown location",
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          SizedBox(
                            width: double.infinity,
                            child: SecondaryButton(
                              onPressed: getCurrentAdress,
                              leadingIcon: Icons.my_location_outlined,
                              text: l10n.currentLocation,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          if (isloading)
            Positioned.fill(
              child: Container(
                color: Colors.black54,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 16),
                        Text(l10n.loadingMessage),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
