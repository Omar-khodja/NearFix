import 'package:firebase_core/firebase_core.dart';
import 'package:fixnear/core/controller/language_cubit/language_cubit.dart';
import 'package:fixnear/core/controller/theme_cubit/theme_cubit.dart';

import 'package:fixnear/core/di/service_locator.dart';
import 'package:fixnear/core/service/firebase_notification_service.dart';
import 'package:fixnear/core/util/app_theme.dart';
import 'package:fixnear/features/auth/controller/auth_cubit/auth_cubit.dart';
import 'package:fixnear/features/auth/controller/auth_cubit/auth_cubit_state.dart';

import 'package:fixnear/features/auth/view/screen/create_account_screen.dart';
import 'package:fixnear/features/auth/view/screen/login_screen.dart';
import 'package:fixnear/features/auth/view/screen/otp_bottom_sheet.dart';
import 'package:fixnear/features/shop/controller/shop_cubit/shop_cubit.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:fixnear/splash_screen.dart';
import 'package:fixnear/navigation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:toastification/toastification.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await dotenv.load(fileName: ".env");
  MapboxOptions.setAccessToken(dotenv.env['MAPBOX_ACCESS_TOKEN']!);

  await setupServiceLocator();
  await sl<FirebaseNotificationService>().initialize();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<AuthCubit>()),
        BlocProvider(create: (context) => sl<LanguageCubit>()),
        BlocProvider(create: (context) => sl<ThemeCubit>()),
      ],
      child: const ToastificationWrapper(child: MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, Locale>(
      builder: (context, locale) {
        return BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, state) {
            return MaterialApp(
              title: 'Flutter Demo',
              locale: locale,
              supportedLocales: const [Locale('en'), Locale('ar')],
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: state,
              themeAnimationDuration: const Duration(milliseconds: 400),
              themeAnimationCurve: Curves.easeInOut,
              home: BlocConsumer<AuthCubit, AuthCubitState>(
                listener: (context, state) {
                  if (state is AuthFailedState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        duration: const Duration(seconds: 3),
                        backgroundColor: Theme.of(context).colorScheme.error,
                        content: Text(state.message),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  if (state is AuthLoadingState) {
                    return const SplashScreen();
                  }

                  if (state is AuthenticatedState) {
                    return MultiBlocProvider(
                      providers: [
                        BlocProvider(create: (context) => sl<ShopCubit>()),
                      ],
                      child: const NavigationScreen(),
                    );
                  }
                  if (state is OTPCodeSent) {
                    return OTPBottomSheet(
                      user: state.user,
                      verificationId: state.verificationId,
                      isSignUp: state.isSignUp,
                    );
                  }
                  if (state is AuthCreateAccountState) {
                    return const CreateAccountScreen();
                  }

                  return const LoginScreen();
                },
              ),
            );
          },
        );
      },
    );
  }
}
