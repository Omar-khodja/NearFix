import 'package:firebase_core/firebase_core.dart';
import 'package:fixnear/core/controler/language%20cubit/language_cubit.dart';
import 'package:fixnear/core/controler/theme%20cubit/theme_cubit.dart';
import 'package:fixnear/core/di/service_locator.dart';
import 'package:fixnear/core/theme/app_theme.dart';
import 'package:fixnear/core/controler/auth%20cubit/auth_cubit.dart';
import 'package:fixnear/core/controler/auth%20cubit/auth_cubit_state.dart';
import 'package:fixnear/features/Auth/view/Screen/create_account_screen.dart';
import 'package:fixnear/features/Auth/view/Screen/login_screen.dart';
import 'package:fixnear/features/Auth/view/Screen/otpbottom_sheet.dart';
import 'package:fixnear/features/shope/controler/shop_cubit/shop_cubit.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:fixnear/splashscreen.dart';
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
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<AuthCubit>()),
        BlocProvider(create: (context) => sl<LanguageCubit>()),
        BlocProvider(create: (context) => sl<ThemeCubit>()),
        BlocProvider(create: (context) => sl<ShopCubit>()),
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
                    return const Splashscreen();
                  }

                  if (state is AuthenticatedState) {
                    return const NavigationScreen();
                  }
                  if (state is OtpCodeSent) {
                    return OtpBottomSheet(
                      user: state.user,
                      verificationId: state.verificationId,
                      isSingUp: state.isSingUp,
                    );
                  }
                  if (state is AuthCreateAccounteState) {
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
