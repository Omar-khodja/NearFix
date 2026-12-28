import 'package:fixnear/core/widget/error_card.dart';
import 'package:fixnear/features/notification/controller/cubit/accept_notification_cubit.dart';
import 'package:fixnear/features/notification/controller/request_notification_cubit/request_notification_cubit.dart';
import 'package:fixnear/features/notification/model/notification_request_model.dart';
import 'package:fixnear/features/notification/view/widget/accept_notification_card.dart';
import 'package:fixnear/features/notification/view/widget/request_notification_card.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key, required this.isCustomer});

  final bool isCustomer;

  @override
  Widget build(BuildContext context) {
    // Customers have no RequestNotificationCubit, so don't look for it
    final requestState = isCustomer
        ? null
        : context.watch<RequestNotificationCubit>().state;
    final acceptState = context.watch<AcceptNotificationCubit>().state;

    final children = <Widget>[
      // REQUESTS (providers only)
      if (requestState is RequestNotificationLoading) _skeleton(),
      if (requestState is RequestNotificationError) const ErrorCard(),
      if (requestState is RequestNotificationData)
        for (final notification in requestState.notifications)
          RequestNotificationCard(
            notification: notification,
            distance: requestState.distance
                ?.where((e) => e['id'] == notification.id)
                .firstOrNull?['distance'],
          ),

      // ACCEPTED
      if (acceptState is AcceptNotificationLoading) _skeleton(),
      if (acceptState is AcceptNotificationError) const ErrorCard(),
      if (acceptState is AcceptNotificationData)
        for (final notification in acceptState.notifications)
          AcceptNotificationCard(notification: notification),
    ];

    if (children.isEmpty) {
      return Center(child: Text(AppLocalizations.of(context)!.noNotifications));
    }

    return ListView(padding: const EdgeInsets.all(8), children: children);
  }

  Widget _skeleton() {
    return Skeletonizer(
      child: RequestNotificationCard(
        notification: NotificationRequestModel.empty(),
        distance: '2.5',
      ),
    );
  }
}
