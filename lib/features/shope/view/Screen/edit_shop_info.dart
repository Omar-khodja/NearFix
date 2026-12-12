import 'dart:io';

import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/profile/view/widget/section_title_widget.dart';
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
        _imageFile ?? File(""),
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
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.editShop)),
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: .start,
                    crossAxisAlignment: .start,
                    children: [
                      Center(
                        child: GestureDetector(
                          onTap: pickeImage,
                          child: CircleAvatar(
                            backgroundColor: Theme.of(context)
                                .colorScheme
                                .surface,
                            radius: 50,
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
                                    widget.shop.imageUrl!.trim().isEmpty &&
                                        _imageFile == null)
                                ? Center(
                                    child: Icon(
                                      Icons.store,
                                      size: 40,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SecondaryButton(
                        onPressed: pickeImage,
                        text: AppLocalizations.of(context)!.changePicture,
                      ),

                      const SizedBox(height: 24),

                      TextFormField(
                        controller: _shopNameController,
                        decoration: InputDecoration(
                          
                          labelText: AppLocalizations.of(context)!.shopName,
                          border: const OutlineInputBorder(),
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
                          border: const OutlineInputBorder(),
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
                        validator: (value) {
                          if (value == null) {
                            return AppLocalizations.of(context)!.selectShopType;
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)!.phoneNumber,
                          border: const OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)!
                                .phoneNumberRequired;
                          }
                          if (value.length < 10 || value.length > 10) {
                            return AppLocalizations.of(context)!
                                .invalidPhoneNumber;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      if (_shopType == "Shop")
                        SectionTitleWidget(
                          title: AppLocalizations.of(context)!.shopAddress,
                        ),
                      if (_shopType == "Shop")
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                _address ?? "Unkown",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton.icon(
                              onPressed: getCurrentAdress,
                              icon: const Icon(Icons.my_location),
                              label: Text(
                                AppLocalizations.of(context)!.currentLocation,
                              ),
                            ),
                          ],
                        ),

                      const SizedBox(height: 32),

                      SizedBox(
                        width: double.infinity,
                        child: PrimaryButton(
                          onPressed: saveChanges,
                          text: AppLocalizations.of(context)!.saveChanges,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (isloading)
            Positioned.fill(
              child: Container(
                color: Colors.black.withValues(alpha: .8),
                child: Center(
                  child: Column(
                    mainAxisSize: .min,
                    children: [
                      const CircularProgressIndicator(),
                      Text(AppLocalizations.of(context)!.loadingMessage),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
