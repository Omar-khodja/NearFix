part of 'request_notification_cubit.dart';

sealed class RequestNotificationState extends Equatable {
  const RequestNotificationState();

  @override
  List<Object> get props => [];
}

final class RequestNotificationCubitInitial extends RequestNotificationState {}

final class RequestNotificationData extends RequestNotificationState {
  const new(this.notifications,this.distance);
  final List<NotificationRequestModel> notifications;
  final List<Map<String, String?>>? distance;
  @override
  List<Object> get props => [notifications];
}

final class RequestNotificationError extends RequestNotificationState {
  const new(this.errorMessage);
  final String errorMessage;
  @override
  List<Object> get props => [errorMessage];
}

final class RequestNotificationLoading extends RequestNotificationState {}
