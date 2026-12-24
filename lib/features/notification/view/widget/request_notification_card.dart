import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/notification/model/notification_model.dart';
import 'package:flutter/material.dart';

class RequestNotificationCard extends StatelessWidget {
  const RequestNotificationCard({
    super.key,
    required this.notification,
     this.distance,
  });
  final NotificationModel notification;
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
                const SizedBox(width: 5),
                Column(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      notification.fullName,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "${timeAgo(notification.requestDate)} . ${distance ?? ""}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    onPressed: () {},
                    text: "Cansel",
                    leadingIcon: Icons.close,
                    leadingIconColor: Colors.red,
                    textColor: Colors.red,
                  ),
                ),
                Expanded(
                  child: PrimaryButton(
                    onPressed: () {},
                    text: "Accept",
                    leadingIcon: Icons.check,
                  ),
                ),
              ],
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
