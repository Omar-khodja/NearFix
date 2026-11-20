import 'package:fixnear/core/theme/app_theme.dart';
import 'package:fixnear/features/new%20feature/interface/Screen/create_account_screen.dart';
import 'package:fixnear/features/new%20feature/interface/Screen/login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.darkTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/register': (context) => const CreateAccountScreen(),
      },
    );
  }
}
