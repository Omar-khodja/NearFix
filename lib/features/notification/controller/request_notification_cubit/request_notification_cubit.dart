import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/service/location_service.dart';
import 'package:fixnear/core/service/phone_service.dart';
import 'package:fixnear/features/notification/model/notification_request_model.dart';
import 'package:fixnear/features/notification/service/notification_base_datasource.dart';
import 'package:fixnear/features/shop/service/shop_service_datasource.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'request_notification_state.dart';

class RequestNotificationCubit extends Cubit<RequestNotificationState> {
  RequestNotificationCubit({
    required this.phoneservice,
    required this.service,
    required this.locationService,
    required this.shopService,
  }) : super(RequestNotificationCubitInitial());
  final NotificationBaseDatasource service;
  final PhoneService phoneservice;
  final LocationService locationService;
  final ShopServiceDatasource shopService;
  StreamSubscription? _streamSubscription;

  Future<void> listenRequestNotifications() async {
    emit(RequestNotificationLoading());
    
    await _streamSubscription?.cancel();
    final shop = await _featchShop();

    _streamSubscription = service
        .featchRequestNotification()
        .asyncMap((notifications) => _toState(notifications, shop))
        .listen(emit, onError: (e) => emit(RequestNotificationError(e)));
  }

  Future<RequestNotificationState> _toState(
    List<NotificationRequestModel> notifications,
    ShopModel? shop,
  ) async {
    if (notifications.isEmpty) return RequestNotificationCubitInitial();

    if (shop == null) return RequestNotificationData(notifications, null);

    final distances = await Future.wait(
      notifications.map((item) async {
        final dis = await locationService.distanceBetween(
          item.lat,
          item.lon,
          shop.latitude,
          shop.longitude,
        );
        return {'id': item.id, 'distance': dis};
      }),
    );
    return RequestNotificationData(notifications, distances);
  }

  Future<ShopModel?> _featchShop() async {
    final response = await shopService.fetchShop(null);
    return response.fold(
      ifLeft: (e) {
        AppLogger.e(e);
        return null;
      },
      ifRight: (value) => value,
    );
  }

  Future<void> acceptRequest(
    String notid,
    String clientId,
    ShopModel shop,
  ) async {
    final response = await service.acceptRequest(notid, clientId, shop);
    response.fold(
      ifLeft: (error) => emit(RequestNotificationError(error)),
      ifRight: (_) {
        if (state is RequestNotificationData) {
          final distance = (state as RequestNotificationData).distance;
          final notifications = (state as RequestNotificationData).notifications
              .map(
                (notification) => notification.id == notid
                    ? notification.copyWith(state: true)
                    : notification,
              )
              .toList();

          emit(RequestNotificationData(notifications, distance));
        }
      },
    );
  }

  Future<void> cancelRequest(String notid) async {
    final response = await service.cancelRequest(notid);
    response.fold(
      ifLeft: (error) => emit(RequestNotificationError(error)),
      ifRight: (_) {
        final currentState = state;

        if (currentState is RequestNotificationData) {
          final notifications = currentState.notifications
              .where((notification) => notification.id != notid)
              .toList();

          if (currentState.distance != null) {
            final distance = currentState.distance!
                .where((element) => element["id"] != notid)
                .toList();
            emit(RequestNotificationData(notifications, distance));
          }
          emit(RequestNotificationData(notifications, null));
        }
      },
    );
  }

  Future<void> callPhone(String number) async {
    await phoneservice.callNumber(number);
  }

  Future<void> getDirection({
    required double clientLat,
    required double clientLng,
  }) async {
    await locationService.getDirections(
      clientLat: clientLat,
      clientLng: clientLng,
    );
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
