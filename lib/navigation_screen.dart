import 'package:fixnear/core/controler/auth%20cubit/auth_cubit.dart';
import 'package:fixnear/core/controler/auth%20cubit/auth_cubit_state.dart';
import 'package:fixnear/core/di/service_locator.dart';
import 'package:fixnear/features/chat/view/Screen/chat_screen.dart';
import 'package:fixnear/features/explore/controler/explore_cubit.dart';
import 'package:fixnear/features/explore/view/Screen/explore_screen.dart';
import 'package:fixnear/features/profile/view/Screen/profile_screen.dart';
import 'package:fixnear/features/shope/controler/Menu_cubit/menu_cubit.dart';
import 'package:fixnear/features/shope/view/Screen/shope_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int currentIndex = 0;
  int drawerIndex = 0;
  final List<Widget> providerScreens = [
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ExploreCubit>()),
      ],
      child: const ExploreScreen(),
    ),

    const ChatScreen(),
    BlocProvider(
      create: (context) => sl<MenuCubit>(),
      child: const ShopeScreen(),
    ),
    const ProfileScreen(),
  ];
  final List<Widget> customerScreens = [
    BlocProvider(
      create: (context) => sl<ExploreCubit>(),
      child: const ExploreScreen(),
    ),
    const ChatScreen(),

    const ProfileScreen(),
  ];
  static const List<String> customerTitles = ["Explore", "Chat", "Profile"];
  static const List<String> providerTitles = [
    "Explore",
    "Chat",
    "Shope",
    "Profile",
  ];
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
                const BottomNavigationBarItem(
                  icon: Icon(Icons.explore),
                  label: "Explore",
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.chat),
                  label: "Chat",
                ),
                if (state.user.userType != "customer")
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.store),
                    label: "Shope",
                  ),

                const BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: "Profile",
                ),
              ],
              elevation: 4,
              selectedItemColor: Theme.of(context).colorScheme.primary,
              unselectedItemColor: Theme.of(context).colorScheme.tertiary,
            ),
          );
        }
        return const SizedBox();
      },
    );
  }
}
