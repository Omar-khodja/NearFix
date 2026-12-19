import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/shope/service/shop_service_datasource.dart';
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

  final ShopeServiceDatasource service;
  final ImagePicker imagePicker;
  Future<void> featchShop() async {
    final response = await service.featchShop();
    response.fold(
      ifLeft: (value) => emit(ShopError(value)),
      ifRight: (value) async {
        AppLogger.i(value.imageUrl ?? "Unkown");
        emit(ShopData(shop: value));
        await syncTracking();
      },
    );
  }

  Future<String?> getAddress() async {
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

  Future<void> saveChanges(ShopModel shop, File? shopImage) async {
    final response = await service.saveChanges(shop, shopImage);
    response.fold(
      ifLeft: (value) {
        toastification.show(title: Text(value), type: .error);
      },
      ifRight: (value) {
        emit(ShopData(shop: shop));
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
    await Future.delayed(const Duration(seconds: 10));
    final current = state;
    if (current is! ShopData) return;
    if (current.shop.isOpen == false) return;

    final shouldTrack =
        current.shop.shoptype == "Mobile" && current.shop.isOpen;
    if (shouldTrack == _isTracking) return; // nothing to change
    _isTracking = shouldTrack;

    if (!shouldTrack) {
      await service.stopLiveLocation();
      return;
    }

    final result = await service.startLiveLocation(
      onError: (e) => AppLogger.w(e),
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
