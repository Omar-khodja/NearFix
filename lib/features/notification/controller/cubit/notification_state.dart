part of 'notification_cubit.dart';

sealed class NotificationState extends Equatable {
  const NotificationState();

  @override
  List<Object> get props => [];
}

final class NotificationCubitInitial extends NotificationState {}

final class NotificationData extends NotificationState {
  const new(this.notifications,this.distance);
  final List<NotificationRequestModel> notifications;
  final List<Map<String, String?>>? distance;
  @override
  List<Object> get props => [notifications];
}

final class NotificationError extends NotificationState {
  const new(this.errorMessage);
  final String errorMessage;
  @override
  List<Object> get props => [errorMessage];
}

final class NotificationLoading extends NotificationState {}
