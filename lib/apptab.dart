import 'package:fixnear/core/di/service_locator.dart';
import 'package:fixnear/features/chat/view/screen/chat_screen.dart';
import 'package:fixnear/features/explore/controller/explore_cubit.dart';
import 'package:fixnear/features/explore/view/screen/explore_screen.dart';
import 'package:fixnear/features/notification/controller/cubit/accept_notification_cubit.dart';
import 'package:fixnear/features/notification/controller/request_notification_cubit/request_notification_cubit.dart';
import 'package:fixnear/features/notification/view/screen/notification_screen.dart';
import 'package:fixnear/features/profile/view/screen/profile_screen.dart';
import 'package:fixnear/features/shop/controller/menu_cubit/menu_cubit.dart';
import 'package:fixnear/features/shop/controller/shop_cubit/shop_cubit.dart';
import 'package:fixnear/features/shop/view/screen/shop_screen.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppTab {
  const AppTab({required this.title, required this.icon, required this.screen});

  final String title;
  final IconData icon;
  final Widget screen;
}

List<AppTab> buildTabs(AppLocalizations l10n, {required bool isCustomer}) {
  return [
    AppTab(
      title: l10n.explore,
      icon: Icons.explore,
      screen: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => sl<ExploreCubit>()),
          BlocProvider(create: (_) => sl<ShopCubit>()),
        ],
        child: const ExploreScreen(),
      ),
    ),
    AppTab(title: l10n.chat, icon: Icons.chat, screen: const ChatScreen()),
    AppTab(
      title: l10n.notification,
      icon: Icons.notifications_outlined,
      screen: MultiBlocProvider(
        providers: [
          if (!isCustomer)
            BlocProvider(
              create: (_) =>
                  sl<RequestNotificationCubit>()..listenRequestNotifications(),
            ),
          BlocProvider(
            create: (_) =>
                sl<AcceptNotificationCubit>()..listenAcceptNotifications(),
          ),
        ],
        child:  NotificationScreen(isCustomer: isCustomer,),
      ),
    ),
    if (!isCustomer)
      AppTab(
        title: l10n.shop,
        icon: Icons.store,
        screen: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<MenuCubit>()),
            BlocProvider(create: (_) => sl<ShopCubit>()),
          ],
          child: const ShopScreen(),
        ),
      ),
    AppTab(
      title: l10n.profile,
      icon: Icons.person,
      screen: const ProfileScreen(),
    ),
  ];
}
