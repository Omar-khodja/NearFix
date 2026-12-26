import 'package:fixnear/features/notification/controller/cubit/accept_notification_cubit.dart';
import 'package:fixnear/features/notification/controller/request_notification_cubit/request_notification_cubit.dart';
import 'package:fixnear/features/notification/model/notification_request_model.dart';
import 'package:fixnear/features/notification/view/widget/accept_notification_card.dart';
import 'package:fixnear/features/notification/view/widget/request_notification_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NotificationScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    context.read<RequestNotificationCubit>().listenRequestNotifications();
    context.read<RequestNotificationCubit>().listenRequestNotifications();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsGeometry.all(8),
      child: Column(
        children: [
          Expanded(
            child:
                BlocBuilder<RequestNotificationCubit, RequestNotificationState>(
                  builder: (context, state) {
                    return switch (state) {
                      RequestNotificationData() => ListView.builder(
                        itemCount: state.notifications.length,
                        itemBuilder: (context, index) {
                          String? distance;
                          if (state.distance != null) {
                            distance =
                                state.distance!
                                    .where(
                                      (element) =>
                                          element["id"] ==
                                          state.notifications[index].id,
                                    )
                                    .firstOrNull?["distance"] ??
                                "";
                          }

                          return RequestNotificationCard(
                            notification: state.notifications[index],
                            distance: distance,
                          );
                        },
                      ),

                      RequestNotificationLoading() => Skeletonizer(
                        child: ListView.builder(
                          itemCount: 3,
                          itemBuilder: (context, index) =>
                              RequestNotificationCard(
                                notification: NotificationRequestModel.empty(),
                                distance: "2.5",
                              ),
                        ),
                      ),
                      RequestNotificationCubitInitial() => Center(
                        child: Text(
                          "No Notification yet!",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      RequestNotificationError() => Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Card(
                            color: Theme.of(context).colorScheme.errorContainer,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 32,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.error_outline_rounded,
                                    size: 56,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onErrorContainer,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    "Something went wrong",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onErrorContainer,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "An unexpected error occurred. Please try again.",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onErrorContainer,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    };
                  },
                ),
          ),
          Expanded(
            child:
                BlocBuilder<AcceptNotificationCubit, AcceptNotificationState>(
                  builder: (context, state) {
                    return switch (state) {
                      AcceptNotificationData() => ListView.builder(
                        itemCount: state.notifications.length,
                        itemBuilder: (context, index) {
                          return AcceptNotificationCard(
                            notification: state.notifications[index],
                          );
                        },
                      ),

                      AcceptNotificationLoading() => Skeletonizer(
                        child: ListView.builder(
                          itemCount: 3,
                          itemBuilder: (context, index) =>
                              RequestNotificationCard(
                                notification: NotificationRequestModel.empty(),
                                distance: "2.5",
                              ),
                        ),
                      ),
                      AcceptNotificationCubitInitial() => Center(
                        child: Text(
                          "No Notification yet!",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      AcceptNotificationError() => Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Card(
                            color: Theme.of(context).colorScheme.errorContainer,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 32,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.error_outline_rounded,
                                    size: 56,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onErrorContainer,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    "Something went wrong",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onErrorContainer,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "An unexpected error occurred. Please try again.",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onErrorContainer,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    };
                  },
                ),
          ),
        ],
      ),
    );
  }
}
