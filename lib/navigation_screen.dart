import 'package:fixnear/core/di/service_locator.dart';
import 'package:fixnear/features/auth/controller/auth_cubit/auth_cubit.dart';
import 'package:fixnear/features/auth/controller/auth_cubit/auth_cubit_state.dart';
import 'package:fixnear/features/explore/controller/explore_cubit.dart';
import 'package:fixnear/features/chat/view/screen/chat_screen.dart';
import 'package:fixnear/features/explore/view/screen/explore_screen.dart';
import 'package:fixnear/features/notification/controller/cubit/accept_notification_cubit.dart';
import 'package:fixnear/features/notification/controller/request_notification_cubit/request_notification_cubit.dart';
import 'package:fixnear/features/notification/view/screen/notification_screen.dart';
import 'package:fixnear/features/profile/view/screen/profile_screen.dart';
import 'package:fixnear/features/shop/controller/menu_cubit/menu_cubit.dart';
import 'package:fixnear/features/shop/view/screen/shop_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixnear/l10n/app_localizations.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int currentIndex = 0;
  int drawerIndex = 0;
  late List<String> providerTitles;
  late List<String> customerTitles;

  final List<Widget> providerScreens = [
    MultiBlocProvider(
      providers: [BlocProvider(create: (context) => sl<ExploreCubit>())],
      child: const ExploreScreen(),
    ),

    const ChatScreen(),
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<RequestNotificationCubit>()..listenRequestNotifications()),
        BlocProvider(create: (context) => sl<AcceptNotificationCubit>()..listenAcceptNotifications()),
      ],
      child: const NotificationScreen(),
    ),
    MultiBlocProvider(
      providers: [BlocProvider(create: (context) => sl<MenuCubit>())],
      child: const ShopScreen(),
    ),
    const ProfileScreen(),
  ];
  //////////////////////////////
  final List<Widget> customerScreens = [
    BlocProvider(
      create: (context) => sl<ExploreCubit>(),
      child: const ExploreScreen(),
    ),
    const ChatScreen(),
    BlocProvider(
      create: (context) => sl<AcceptNotificationCubit>()..listenAcceptNotifications(),
      child: const NotificationScreen(),
    ),
    const ProfileScreen(),
  ];
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    providerTitles = [
      AppLocalizations.of(context)!.explore,
      AppLocalizations.of(context)!.chat,
      AppLocalizations.of(context)!.notification,
      AppLocalizations.of(context)!.shop,
      AppLocalizations.of(context)!.profile,
    ];

    customerTitles = [
      AppLocalizations.of(context)!.explore,
      AppLocalizations.of(context)!.chat,
      AppLocalizations.of(context)!.notification,
      AppLocalizations.of(context)!.profile,
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthCubitState>(
      builder: (context, state) {
        if (state is AuthenticatedState) {
          return Scaffold(
            appBar: AppBar(
              title: state.user.userType == "customer"
                  ? Text(customerTitles[currentIndex])
                  : Text(providerTitles[currentIndex]),
            ),

            body: IndexedStack(
              index: currentIndex,
              children: state.user.userType == "customer"
                  ? customerScreens
                  : providerScreens,
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (value) => setState(() {
                currentIndex = value;
              }),
              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.explore),
                  label: AppLocalizations.of(context)!.explore,
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.chat),
                  label: AppLocalizations.of(context)!.chat,
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.notifications_outlined),
                  label: AppLocalizations.of(context)!.notification,
                ),
                if (state.user.userType != "customer")
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.store),
                    label: AppLocalizations.of(context)!.shop,
                  ),

                BottomNavigationBarItem(
                  icon: const Icon(Icons.person),
                  label: AppLocalizations.of(context)!.profile,
                ),
              ],
              elevation: 4,
              selectedItemColor: Theme.of(context).colorScheme.primary,
              unselectedItemColor: Theme.of(context).colorScheme.outline,
            ),
          );
        }
        return const SizedBox();
      },
    );
  }
}
