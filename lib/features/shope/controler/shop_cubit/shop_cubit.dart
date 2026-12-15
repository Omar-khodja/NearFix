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
  ShopCubit({
    required this.service,
    required this.imagePicker,
  }) : super(ShopInitial());
  final ShopeServiceDatasource service;
  final ImagePicker imagePicker;
  Future<void> featchShop() async {
    final response = await service.featchShop();
    response.fold(
      ifLeft: (value) => emit(ShopError(value)),
      ifRight: (value) {
        AppLogger.i(value.imageUrl ?? "Unkown");
        return emit(ShopData(shop: value));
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
    response.fold(
      ifLeft: (value) {},
      ifRight: (value) {
        final currentState = (state as ShopData).shop;

        emit(ShopData(shop: currentState.copyWith(isOpen: isOpen)));
      },
    );
  }


}
