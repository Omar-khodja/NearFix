import 'package:equatable/equatable.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/service/location_service.dart';
import 'package:fixnear/core/service/phone_service.dart';
import 'package:fixnear/features/notification/model/notification_request_model.dart';
import 'package:fixnear/features/notification/service/notification_base_datasource.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit({
    required this.phoneservice,
    required this.service,
    required this.locationService,
  }) : super(NotificationCubitInitial());
  final NotificationBaseDatasource service;
  final PhoneService phoneservice;
  final LocationService locationService;

  Future<void> featchNotifications() async {
    emit(NotificationLoading());
    final response = await service.featchAllNotification();
    response.fold(
      ifLeft: (error) => emit(NotificationError(error)),
      ifRight: (notifications) async {
        if (notifications.isEmpty) {
          emit(NotificationCubitInitial());
        }
        List<Map<String, String?>>? distances;
        final shop = await _featchShop();
        if (shop != null) {
          distances = await Future.wait(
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
        }
        emit(NotificationData(notifications, distances));
      },
    );
  }

  Future<ShopModel?> _featchShop() async {
    final response = await service.fetchShop();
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
      ifLeft: (error) => emit(NotificationError(error)),
      ifRight: (_) {
        if (state is NotificationData) {
          final distance = (state as NotificationData).distance;
          final notifications = (state as NotificationData).notifications
              .map(
                (notification) => notification.id == notid
                    ? notification.copyWith(state: true)
                    : notification,
              )
              .toList();

          emit(NotificationData(notifications, distance));
        }
      },
    );
  }

  Future<void> cancelRequest(String notid) async {
    final response = await service.cancelRequest(notid);
    response.fold(
      ifLeft: (error) => emit(NotificationError(error)),
      ifRight: (_) {
        final currentState = state;

        if (currentState is NotificationData) {
          final notifications = currentState.notifications
              .where((notification) => notification.id != notid)
              .toList();

          if (currentState.distance != null) {
            final distance = currentState.distance!
                .where((element) => element["id"] != notid)
                .toList();
            emit(NotificationData(notifications, distance));
          }
          emit(NotificationData(notifications, null));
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
}
