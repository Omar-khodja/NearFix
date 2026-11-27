import 'package:firebase_core/firebase_core.dart';
import 'package:fixnear/core/di/service_locator.dart';
import 'package:fixnear/core/theme/app_theme.dart';
import 'package:fixnear/features/Auth/controler/auth_cubit.dart';
import 'package:fixnear/features/Auth/controler/auth_cubit_state.dart';
import 'package:fixnear/features/Auth/view/Screen/login_screen.dart';
import 'package:fixnear/features/home/view/Screen/home_screen.dart';
import 'package:fixnear/features/splashscreen.dart';
import 'package:fixnear/navigation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await setupServiceLocator();
  runApp(
    BlocProvider(create: (context) => sl<AuthCubit>(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.darkTheme,
      home: BlocConsumer<AuthCubit, AuthCubitState>(
        listener: (context, state) {
          debugPrint("ROOT Lis: ${state.runtimeType}");

          debugPrint('State => ${state.runtimeType}');
          if (state is AuthFailedState) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          debugPrint("ROOT BUILDER: ${state.runtimeType}");
          return switch (state) {
            AuthInitState() => const LoginScreen(),
            AuthenticatedState() => const NavigationScreen(),
            AuthFailedState() => const LoginScreen(),
            AuthLoadingState() => const Splashscreen(),
          };
        },
      ),
    );
  }
}
