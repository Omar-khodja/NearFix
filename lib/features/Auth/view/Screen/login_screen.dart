import 'package:fixnear/core/widget/custom_edite_text.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/core/controler/auth%20cubit/auth_cubit.dart';
import 'package:fixnear/features/Auth/view/Screen/create_account_screen.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late double height;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  didChangeDependencies() {
    super.didChangeDependencies();
    height = MediaQuery.of(context).size.height;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _formKey.currentState?.dispose();
    super.dispose();
  }

  void _onCreateAccountepress() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CreateAccountScreen()),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().signIn(
        emailController.text,
        passwordController.text,
      );
    }
  }

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    if (!value.contains('@')) {
      return 'Enter a valid email';
    }

    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'password is required';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).colorScheme.primary,
                          blurRadius: 120,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        "assets/logo.png",
                        height: height * 0.1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    AppLocalizations.of(context)!.authTitle,
                    style: Theme.of(context).textTheme.headlineLarge!
                        .copyWith(
                      color: Theme.of(context).colorScheme.onSurface
                          .withValues(alpha: .8),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    AppLocalizations.of(context)!.authBio,
                    style: Theme.of(context).textTheme.bodyLarge!
                        .copyWith(
                      color: Theme.of(context).colorScheme.onSurface
                          .withValues(alpha: .8),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: PrimaryButton(onPressed: () {}, text: AppLocalizations.of(context)!.logIn,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: SecondaryButton(
                          textColor: Theme.of(context).colorScheme.onSurface,
                          borderColor: Theme.of(context).colorScheme.onSurface,
                          onPressed: _onCreateAccountepress,
                          text: AppLocalizations.of(context)!.createAccount,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 48),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).colorScheme.surfaceContainer
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 24),

                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.email,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          CustomEditeText(
                            conteoller: emailController,
                            text: "techrepair@fixnear.io ",
                            icon: Icons.email,
                            validator: (value) => emailValidator(value),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppLocalizations.of(context)!.password,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              Text(
                                AppLocalizations.of(context)!.forgotPassword,
                                style: Theme.of(context).textTheme.bodyLarge!
                                    .copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary,
                                    ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),

                          CustomEditeText(
                            conteoller: passwordController,
                            text: "********",
                            icon: Icons.lock,
                            validator: (value) => passwordValidator(value),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: PrimaryButton(
                                  onPressed: _submit,
                                  tailingicon: Icons.login,
                                  text: AppLocalizations.of(context)!.signIn,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
