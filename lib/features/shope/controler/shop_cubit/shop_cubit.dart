import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/shope/service/shop_service_datasource.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

part 'shop_state.dart';

class ShopCubit extends Cubit<ShopState> {
  ShopCubit({required this.service, required this.imagePicker})
    : super(ShopInitial());
  final ShopeServiceDatasource service;
  final ImagePicker imagePicker;
  Future<void> featchShop() async {
    final response = await service.featchShop();
    response.fold(
      ifLeft: (value) => emit(ShopError(value)),
      ifRight: (value) => emit(ShopData(shop: value)),
    );
  }

  Future<void> getAddress() async {
    final currentstate = (state as ShopData);
    final adress = await service.getCurrentLocation();
    adress.fold(
      ifLeft: (value) =>
          emit(ShopData(shop: currentstate.shop, errorMessage: value)),
      ifRight: (value) =>
          emit(ShopData(shop: currentstate.shop.copyWith(address: value))),
    );
  }

  Future<File?> pickeImag() async {
    final XFile? image = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80
    );

    if (image == null) return null;

    return File(image.path);
  }
}
