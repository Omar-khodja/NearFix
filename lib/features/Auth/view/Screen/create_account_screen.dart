import 'package:fixnear/core/widget/custom_edite_text.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:flutter/material.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  late double height;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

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
    formKey.currentState?.dispose();
    super.dispose();
  }
  void _onSingInPress() {
    Navigator.pushNamed(context, '/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).colorScheme.primary
                            .withValues(alpha: 0.5),
                        blurRadius: 100,
                        spreadRadius: 3,
                        offset: Offset.zero, 
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset("assets/logo.png", height: height * 0.1),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Find Trusted Phone Repairs In Minutes",
                  style: Theme.of(context).textTheme.headlineLarge!
                      .copyWith(color: Colors.white.withValues(alpha: 0.8)),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  "Instant diagnostics, mobile technicians to your door, or nearby verified repair stores.",
                  style: Theme.of(context).textTheme.bodyLarge!
                      .copyWith(color: Colors.white.withValues(alpha: 0.5)),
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
                        text: "Sign in",
                      ),
                    ),
                    Expanded(
                      child: PrimaryButton(
                        onPressed: () {},
                        text: "Create Account",
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 48),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const SizedBox(height: 24),

                Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),

                      Text(
                        "FULL NAME",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),

                      CustomEditeText(
                        conteoller: fullNameController,
                        text: "full name",
                        icon: Icons.person,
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
                      ),
                      Text(
                        "EMAIL",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      CustomEditeText(
                        conteoller: emailController,
                        text: "techrepair@fixnear.io ",
                        icon: Icons.email,
                      ),
                      const SizedBox(height: 12),

                      Text(
                        "PASSWORD",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),

                      CustomEditeText(
                        conteoller: passwordController,
                        text: "********",
                        icon: Icons.email,
                      ),

                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: PrimaryButton(
                              onPressed: () {},
                              text: "Create Account",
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
        ],
      ),
    );
  }
}
