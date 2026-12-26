import 'package:fixnear/apptab.dart';
import 'package:fixnear/features/auth/controller/auth_cubit/auth_cubit.dart';
import 'package:fixnear/features/auth/controller/auth_cubit/auth_cubit_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixnear/l10n/app_localizations.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthCubitState>(
      builder: (context, state) {
        if (state is AuthenticatedState) {
          final isCustomer = state.user.userType == 'customer';
          return RoleShell(
            key: ValueKey(isCustomer),
            tabs: buildTabs(
              AppLocalizations.of(context)!,
              isCustomer: isCustomer,
            ),
          );
        }
        return const SizedBox();
      },
    );
  }
}

class RoleShell extends StatefulWidget {
  const RoleShell({super.key, required this.tabs});

  final List<AppTab> tabs;

  @override
  State<RoleShell> createState() => _RoleShellState();
}

class _RoleShellState extends State<RoleShell> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(widget.tabs[currentIndex].title)),
      body: IndexedStack(
        index: currentIndex,
        children: [for (final tab in widget.tabs) tab.screen],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (value) => setState(() => currentIndex = value),
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.outline,
        items: [
          for (final tab in widget.tabs)
            BottomNavigationBarItem(icon: Icon(tab.icon), label: tab.title),
        ],
      ),
    );
  }
}
