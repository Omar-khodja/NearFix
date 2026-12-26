import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/notification/controller/request_notification_cubit/request_notification_cubit.dart';
import 'package:fixnear/features/notification/model/notification_request_model.dart';
import 'package:fixnear/features/shop/controller/shop_cubit/shop_cubit.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RequestNotificationCard extends StatelessWidget {
  const RequestNotificationCard({
    super.key,
    required this.notification,
    this.distance,
  });
  final NotificationRequestModel notification;
  final String? distance;
  String timeAgo(DateTime date) {
    final Duration difference = DateTime.now().difference(date);

    if (difference.isNegative) {
      return "Just now";
    }

    if (difference.inSeconds < 60) {
      return "Just now";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes}m";
    } else if (difference.inHours < 24) {
      return "${difference.inHours}h";
    } else if (difference.inDays < 7) {
      return "${difference.inDays}d";
    } else if (difference.inDays < 30) {
      return "${difference.inDays ~/ 7}w";
    } else if (difference.inDays < 365) {
      return "${difference.inDays ~/ 30}mo";
    } else {
      return "${difference.inDays ~/ 365}y";
    }
  }

  void accept(BuildContext context) {
    final shop = context.read<ShopCubit>().state;
    if (shop is ShopData) {
      context.read<RequestNotificationCubit>().acceptRequest(
        notification.id!,
        notification.userid,
        shop.shop,
      );
    }
  }

  void cansel(BuildContext context) {
    context.read<RequestNotificationCubit>().cancelRequest(notification.id!);
  }

  void call(BuildContext context) {
    context.read<RequestNotificationCubit>().callPhone(
      notification.phoneNumber,
    );
  }
  void getDirection(BuildContext context) {
    context.read<RequestNotificationCubit>().getDirection(
      clientLat: notification.lat,
      clientLng: notification.lon,
    );
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: .start,
          children: [
            Row(
              mainAxisAlignment: .start,
              children: [
                CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  radius: 30,
                  backgroundImage:
                      notification.profileImage != null &&
                          notification.profileImage!.isNotEmpty
                      ? NetworkImage(notification.profileImage!)
                      : null,
                  child:
                      notification.profileImage == null ||
                          notification.profileImage!.isEmpty
                      ? Text(
                          notification.fullName.trim().isEmpty
                              ? "?"
                              : notification.fullName
                                    .trim()
                                    .substring(
                                      0,
                                      notification.fullName.trim().length >= 2
                                          ? 2
                                          : 1,
                                    )
                                    .toUpperCase(),
                          style: Theme.of(context).textTheme.bodyLarge,
                        )
                      : null,
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      notification.fullName,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "${timeAgo(notification.requestDate)} ${AppLocalizations.of(context)!.ago} . ${distance ?? ""}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (notification.state == false)
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      onPressed: () => cansel(context),
                      text: AppLocalizations.of(context)!.cancel,
                      leadingIcon: Icons.close,
                      leadingIconColor: Colors.red,
                      textColor: Colors.red,
                    ),
                  ),
                  Expanded(
                    child: PrimaryButton(
                      onPressed: () => accept(context),
                      text: AppLocalizations.of(context)!.accept,
                      leadingIcon: Icons.check,
                    ),
                  ),
                ],
              ),
            if (notification.state == true)
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      onPressed: () {},
                      text: AppLocalizations.of(context)!.chat,
                      leadingIcon: Icons.chat_outlined,
                    ),
                  ),
                  Expanded(
                    child: PrimaryButton(
                      onPressed: () => call(context),
                      text: AppLocalizations.of(context)!.call,
                      leadingIcon: Icons.phone_outlined,
                    ),
                  ),
                ],
              ),
            if (notification.state == true)
              SecondaryButton(
                onPressed: () => getDirection(context),
                leadingIcon: Icons.public,
                text: AppLocalizations.of(context)!.getDirections,
              ),
          ],
        ),
      ),
    );
  }
}

/* @Preview(group: "RequestNotificationCard", name: "Defult", size: Size(400, 800))
Widget requestNotificationCardPreview() {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: AppTheme.darkTheme,
    darkTheme: AppTheme.darkTheme,
    themeMode: ThemeMode.dark,
    home: Scaffold(
      body: Center(
        child: RequestNotificationCard(
          notification: NotificationModel(
            fullName: "Omar Khodja",
            userid: "123",
            requestDate: DateTime.now(),
            lat: 36.47,
            lon: 2.83,
            profileImage: null,
            phoneNumber: "0557982512",
          ),
          distance: "2.5km",
        ),
      ),
    ),
  );
}
 */
