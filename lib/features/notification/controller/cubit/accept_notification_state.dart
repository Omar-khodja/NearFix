part of 'accept_notification_cubit.dart';

sealed class AcceptNotificationState extends Equatable {
  const AcceptNotificationState();

  @override
  List<Object> get props => [];
}

final class AcceptNotificationCubitInitial extends AcceptNotificationState {}

final class AcceptNotificationData extends AcceptNotificationState {
  const new(this.notifications);
  final List<NotificationAccepttModel> notifications;
  @override
  List<Object> get props => [notifications];
}

final class AcceptNotificationError extends AcceptNotificationState {
  const new(this.errorMessage);
  final String errorMessage;
  @override
  List<Object> get props => [errorMessage];
}

final class AcceptNotificationLoading extends AcceptNotificationState {}
