import 'package:fixnear/core/di/service_locator.dart';
import 'package:fixnear/features/chat/view/Screen/chat_screen.dart';
import 'package:fixnear/features/explore/controler/explore_cubit.dart';
import 'package:fixnear/features/explore/view/Screen/explore_screen.dart';
import 'package:fixnear/features/profile/view/Screen/profile_screen.dart';
import 'package:fixnear/features/shope/controler/cubit/service_menu_cubit.dart';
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
  final List<Widget> screens = [
    BlocProvider(
      create: (context) => sl<ExploreCubit>(),
      child: const ExploreScreen(),
    ),
    const ChatScreen(),
    BlocProvider(
      create: (context) => sl<ServiceMenuCubit>(),
      child: const ShopeScreen(),
    ),
    const ProfileScreen(),
  ];
  static const List<String> titles = ["Explore", "Chat", "Shope", "Profile"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titles[currentIndex])),

      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) => setState(() {
          currentIndex = value;
        }),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Shope"),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        elevation: 4,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Theme.of(context).colorScheme.tertiary,
      ),
    );
  }
}
