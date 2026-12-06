import 'package:fixnear/core/widget/custom_edite_text.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/core/controler/auth%20cubit/auth_cubit.dart';
import 'package:fixnear/core/controler/auth%20cubit/auth_cubit_state.dart';
import 'package:fixnear/core/models/user_model.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  late double height;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  UserType selecteType = UserType.customer;

  @override
  didChangeDependencies() {
    super.didChangeDependencies();
    height = MediaQuery.of(context).size.height;
  }

  @override
  void dispose() {
    fullNameController.dispose();
    phoneNumberController.dispose();
    emailController.dispose();
    passwordController.dispose();
    _formKey.currentState?.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().createAccounte(
        fullNameController.text,
        phoneNumberController.text,
        emailController.text,
        passwordController.text,
        selecteType,
      );
    }
  }

  void _onSingInPress() {
    Navigator.of(context).pop();
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'password is required';
    }
    if (value.length < 6) {
      return "Short password";
    }
    return null;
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

  String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone Number is required';
    }
    if (value.length < 10 || value.length > 10) {
      return "Enter valid Phone Number";
    }
    return null;
  }

  String? fullNameeValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full Name is required';
    }
    if (value.length < 4) {
      return "Enter valid Name";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthCubitState>(
      listener: (context, state) {
        if (state is AuthenticatedState && Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) => Scaffold(
        body: SingleChildScrollView(
          child: Stack(
            children: [
              Column(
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
                                offset: Offset.zero,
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
                              child: SecondaryButton(
                                onPressed: _onSingInPress,
                                text: AppLocalizations.of(context)!.logIn,
                                textColor: Theme.of(context)
                                    .colorScheme
                                    .onSurface,
                                borderColor: Theme.of(context)
                                    .colorScheme
                                    .onSurface,
                                    
                              ),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: PrimaryButton(
                                onPressed: () {},
                                text: AppLocalizations.of(context)!
                                    .createAccount,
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
                        color: Theme.of(context).colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 24),

                          Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 12),

                                Text(
                                  AppLocalizations.of(context)!.fullName,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),

                                CustomEditeText(
                                  conteoller: fullNameController,
                                  text: AppLocalizations.of(context)!.fullName,
                                  icon: Icons.person,
                                  validator: (value) =>
                                      fullNameeValidator(value),
                                ),
                                const SizedBox(height: 12),

                                Text(
                                  "PHONE NUMBER",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),

                                CustomEditeText(
                                  conteoller: phoneNumberController,
                                  text: "0123 456 7890",
                                  icon: Icons.phone,
                                  validator: (value) => phoneValidator(value),
                                ),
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

                                Text(
                                  AppLocalizations.of(context)!.password,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),

                                CustomEditeText(
                                  conteoller: passwordController,
                                  text: "********",
                                  icon: Icons.lock,
                                  validator: (value) =>
                                      passwordValidator(value),
                                ),
                                const SizedBox(height: 12),
                                RadioGroup<UserType>(
                                  groupValue: selecteType,
                                  onChanged: (value) => setState(() {
                                    selecteType = value!;
                                  }),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: RadioListTile<UserType>(
                                          value: UserType.customer,
                                          title: Text(
                                            AppLocalizations.of(context)!
                                                .customer,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: RadioListTile<UserType>(
                                          value: UserType.provider,
                                          title: Text(
                                            AppLocalizations.of(context)!
                                                .provider,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: PrimaryButton(
                                        onPressed: _submit,
                                        text: AppLocalizations.of(context)!
                                            .createAccount,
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
              if (state is AuthLoadingState)
                Positioned.fill(
                  child: AbsorbPointer(
                    child: ColoredBox(
                      color: Colors.black54,
                      child: Center(
                        child: Column(
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(height: 8),
                            Text(AppLocalizations.of(context)!.loadingMessage),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
