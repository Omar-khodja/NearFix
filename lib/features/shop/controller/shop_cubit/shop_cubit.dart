import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/shop/service/shop_service_datasource.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toastification/toastification.dart';

part 'shop_state.dart';

class ShopCubit extends Cubit<ShopState> {
  ShopCubit({required this.service, required this.imagePicker})
    : super(ShopInitial());
  bool _isTracking = false;

  final ShopServiceDatasource service;
  final ImagePicker imagePicker;
  Future<void> fetchShop() async {
    final response = await service.fetchShop(null);
    response.fold(
      ifLeft: (value) => emit(ShopError(value)),
      ifRight: (value) async {
        AppLogger.i(value.imageUrl ?? "Unknown");
        emit(ShopData(shop: value));
        await syncTracking();
      },
    );
  }

  Future<Map<String, dynamic>?> getAddress() async {
    final adress = await service.getCurrentLocation();
    return adress.fold(
      ifLeft: (value) {
        toastification.show(title: Text(value), type: .error);
        return null;
      },
      ifRight: (value) => value,
    );
  }

  Future<File?> pickeImag() async {
    final XFile? image = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return null;

    final compressedImage = await FlutterImageCompress.compressAndGetFile(
      image.path,
      '${image.path}_compressed.jpg',
      quality: 80,
      minHeight: 500,
      minWidth: 500,
    );

    if (compressedImage == null) return null;

    return File(compressedImage.path);
  }

  Future<List<File>?> pickMultiImage() async {
    final List<XFile> images = await imagePicker.pickMultiImage(
      imageQuality: 80,
      limit: 3,
    );

    if (images.isEmpty) return null;
    if (images.length > 3) {
      emit(
        ShopData(
          shop: (state as ShopData).shop,
          errorMessage: "You can only select up to 3 images",
        ),
      );
    }
    final compressedImages = await Future.wait(
      images
          .take(3)
          .map(
            (image) => FlutterImageCompress.compressAndGetFile(
              image.path,
              '${image.path}_compressed.jpg',
              quality: 80,
              minHeight: 500,
              minWidth: 500,
            ),
          ),
    );

    return compressedImages
        .whereType<XFile>()
        .map((file) => File(file.path))
        .toList();
  }

  Future<void> saveChanges({
    required ShopModel shop,
    File? shopImage,
    List<File?>? shopImages,
  }) async {
    final response = await service.saveChanges(
      shop: shop,
      image: shopImage,
      shopImages: shopImages,
    );
    response.fold(
      ifLeft: (value) {
        toastification.show(title: Text(value), type: .error);
      },
      ifRight: (value) {
        emit(ShopData(shop: value));
      },
    );
  }

  Future<void> openOrClose(bool isOpen) async {
    final response = await service.openOrClose(isOpen);
    await response.fold(
      ifLeft: (error) async {
        final current = state;
        if (current is ShopData) {
          emit(ShopData(shop: current.shop, errorMessage: error));
        }
      },
      ifRight: (_) async {
        final shop = (state as ShopData).shop;
        emit(ShopData(shop: shop.copyWith(isOpen: isOpen)));

        await syncTracking();
      },
    );
  }

  Future<void> syncTracking() async {
    final current = state;
    if (current is! ShopData) return;

    final shouldTrack =
        current.shop.shopType == "Mobile" && current.shop.isOpen;
    if (shouldTrack == _isTracking) return; // nothing to change
    _isTracking = shouldTrack;

    if (!shouldTrack) {
      await service.stopLiveLocation();
      return;
    }

    final result = await service.startLiveLocation(
      onError: (e) => AppLogger.e(e),
    );
    result.fold(
      ifLeft: (error) {
        _isTracking = false; // allow a retry
        emit(ShopData(shop: current.shop, errorMessage: error));
      },
      ifRight: (_) {},
    );
  }

  @override
  Future<void> close() async {
    await service.stopLiveLocation();
    return super.close();
  }
}
