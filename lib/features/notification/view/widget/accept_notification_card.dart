import 'package:fixnear/core/util/app_theme.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/notification/controller/cubit/accept_notification_cubit.dart';
import 'package:fixnear/features/notification/model/notification_accept_model.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AcceptNotificationCard extends StatelessWidget {
  const AcceptNotificationCard({super.key, required this.notification});
  final NotificationAccepttModel notification;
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

  void call(BuildContext context) {
    context.read<AcceptNotificationCubit>().callPhone(notification.phoneNumber);
  }

  void getDirection(BuildContext context) {
    context.read<AcceptNotificationCubit>().getDirection(notification.shopId);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return Card(
      color: colorScheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: .start,
              children: [
                CircleAvatar(
                  backgroundColor: colorScheme.primary,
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
                          notification.shopName.trim().isEmpty
                              ? "?"
                              : notification.shopName
                                    .trim()
                                    .substring(
                                      0,
                                      notification.shopName.trim().length >= 2
                                          ? 2
                                          : 1,
                                    )
                                    .toUpperCase(),
                          style: Theme.of(context).textTheme.bodyLarge,
                        )
                      : null,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        notification.shopName,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "${timeAgo(notification.accepteDate)} ${AppLocalizations.of(context)!.ago}",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: colorScheme.primary.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: colorScheme.primary,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text(l10n.requestAccepted),
                        const SizedBox(height: 6),
                        Text(
                          "${notification.shopName} ${l10n.requestAcceptedMessage} "
                          
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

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

@Preview(group: "AcceptNotificationCard", name: "Defult", size: Size(400, 800))
Widget requestNotificationCardPreview() {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: AppTheme.darkTheme,
    darkTheme: AppTheme.darkTheme,
    themeMode: ThemeMode.dark,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,

    home: Scaffold(
      body: Center(
        child: AcceptNotificationCard(
          notification: NotificationAccepttModel(
            shopName: "Omar Khodja",
            shopId: "123",
            accepteDate: DateTime.now(),
            profileImage: "",
            phoneNumber: "0557982512",
          ),
        ),
      ),
    ),
  );
}
