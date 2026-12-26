import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/service/location_service.dart';
import 'package:fixnear/core/service/phone_service.dart';
import 'package:fixnear/features/notification/model/notification_accept_model.dart';
import 'package:fixnear/features/notification/service/notification_base_datasource.dart';
import 'package:fixnear/features/shop/service/shop_service_datasource.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'accept_notification_state.dart';

class AcceptNotificationCubit extends Cubit<AcceptNotificationState> {
  AcceptNotificationCubit({
    required this.phoneservice,
    required this.service,
    required this.locationService,
    required this.shopService,
  }) : super(AcceptNotificationLoading());
  final NotificationBaseDatasource service;
  final PhoneService phoneservice;
  final LocationService locationService;
  final ShopServiceDatasource shopService;

  StreamSubscription? _streamSubscription;

  Future<void> listenAcceptNotifications() async {
    emit(AcceptNotificationLoading());
    await _streamSubscription?.cancel();
    service
        .featchAccepttNotification()
        .asyncMap(_toState)
        .listen(emit, onError: (e) => emit(AcceptNotificationError(e)));
  }

  Future<AcceptNotificationState> _toState(
    List<NotificationAccepttModel> notifications,
  ) async {
    if (notifications.isEmpty) {
      return AcceptNotificationCubitInitial();
    }

    return AcceptNotificationData(notifications);
  }

  Future<void> callPhone(String number) async {
    await phoneservice.callNumber(number);
  }

  Future<void> getDirection(String shopid) async {
    final response = await _featchShop(shopid);
    if (response == null) {
      return;
    }
    await locationService.getDirections(
      clientLat: response.latitude,
      clientLng: response.longitude,
    );
  }

  Future<ShopModel?> _featchShop(String shopid) async {
    final response = await shopService.fetchShop(shopid);
    return response.fold(
      ifLeft: (e) {
        AppLogger.e(e);
        return null;
      },
      ifRight: (value) => value,
    );
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
