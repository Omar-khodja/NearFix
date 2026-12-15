import 'dart:io';

import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/shope/controler/shop_cubit/shop_cubit.dart';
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
  String? _shopType;
  File? _imageFile;
  String? _address;
  bool isloading = false;

  @override
  void initState() {
    super.initState();
    _shopType = widget.shop.shoptype;
    _shopNameController.text = widget.shop.shopName;
    _phoneController.text = widget.shop.phoneNumber;
    _address = widget.shop.address;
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
        widget.shop.copyWith(
          shoptype: _shopType,
          shopName: _shopNameController.text,
          phoneNumber: _phoneController.text,
          address: _address,
        ),
        _imageFile,
      );
      setState(() {
        isloading = false;
      });
      if (!mounted) return null;
      Navigator.of(context).pop();
    }
  }

  void pickeImage() async {
    final image = await context.read<ShopCubit>().pickeImag();
    if (image != null) {
      setState(() {
        _imageFile = image;
      });
    }
  }

  void getCurrentAdress() async {
    final currentaddress = await context.read<ShopCubit>().getAddress();
    setState(() {
      _address = currentaddress;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.editShop),
        centerTitle: true,
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: PrimaryButton(
            onPressed: saveChanges,
            text: AppLocalizations.of(context)!.saveChanges,
          ),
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
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: pickeImage,
                          child: Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                              CircleAvatar(
                                radius: 60,
                                backgroundColor: Theme.of(context)
                                    .colorScheme
                                    .surface,
                                backgroundImage: _imageFile == null
                                    ? (widget.shop.imageUrl != null &&
                                              widget.shop.imageUrl!
                                                  .trim()
                                                  .isNotEmpty)
                                          ? NetworkImage(widget.shop.imageUrl!)
                                          : null
                                    : FileImage(_imageFile!),
                                child:
                                    (widget.shop.imageUrl == null ||
                                            widget.shop.imageUrl!
                                                .trim()
                                                .isEmpty) &&
                                        _imageFile == null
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
                                  color: Theme.of(context).colorScheme.primary,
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
                        const SizedBox(height: 16),
                        Text(
                          _shopNameController.text,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _shopType == "Shop"
                              ? AppLocalizations.of(context)!.shope
                              : AppLocalizations.of(context)!.mobileRepair,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // BASIC INFO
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
                          "Basic Information",
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 20),

                        TextFormField(
                          controller: _shopNameController,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!.shopName,
                            prefixIcon: const Icon(Icons.storefront_outlined),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppLocalizations.of(context)!
                                  .shopNameRequired;
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        DropdownButtonFormField<String>(
                          initialValue: _shopType,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!.shopType,
                            prefixIcon: const Icon(Icons.category_outlined),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'Mobile',
                              child: Text(
                                AppLocalizations.of(context)!.mobileRepair,
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'Shop',
                              child: Text(
                                AppLocalizations.of(context)!.generalShop,
                              ),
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
                          "Contact",
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 20),

                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!
                                .phoneNumber,
                            prefixIcon: const Icon(Icons.phone_outlined),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppLocalizations.of(context)!
                                  .phoneNumberRequired;
                            }

                            if (value.length != 10) {
                              return AppLocalizations.of(context)!
                                  .invalidPhoneNumber;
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
                            AppLocalizations.of(context)!.shopAddress,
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
                                  child: Text(_address ?? "Unknown location"),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          SizedBox(
                            width: double.infinity,
                            child: SecondaryButton(
                              onPressed: getCurrentAdress,
                              leadingicon: Icons.my_location_outlined,
                              text: AppLocalizations.of(context)!
                                  .currentLocation,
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
                        Text(AppLocalizations.of(context)!.loadingMessage),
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
