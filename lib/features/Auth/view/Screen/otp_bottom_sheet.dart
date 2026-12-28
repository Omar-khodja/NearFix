import 'package:fixnear/core/models/user_model.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/auth/controller/auth_cubit/auth_cubit.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OTPBottomSheet extends StatefulWidget {
  const OTPBottomSheet({
    super.key,
    required this.verificationId,
    this.user,
    required this.isSignUp,
  });

  final String verificationId;
  final UserModel? user;
  final bool isSignUp;

  @override
  State<OTPBottomSheet> createState() => _OTPBottomSheetState();
}

class _OTPBottomSheetState extends State<OTPBottomSheet> {
  final TextEditingController _otpController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool isLoading = false;

  Future<void> verifyOTP() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
      });
      if (widget.isSignUp) {
        await context.read<AuthCubit>().signIn(
          widget.verificationId,
          _otpController.text,
        );
      } else {
        await context.read<AuthCubit>().createAccount(
          widget.user!.fullName,
          widget.user!.phoneNumber,
          widget.user!.userType,
          _otpController.text,
          widget.verificationId,
        );
      }

      _otpController.clear();

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          Positioned.fill(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 12,
                  right: 12,
                  top: 12,
                  bottom: 20,
                ),
                child: Container(
                  padding: const EdgeInsets.only(
                    left: 12,
                    right: 12,
                    top: 12,
                    bottom: 20,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Theme.of(context).colorScheme.surfaceContainer,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.verifyPhoneNumber,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      Form(
                        key: _formKey,
                        child: TextFormField(
                          controller: _otpController,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!.oTPCode,
                            border: const OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'OTP is required';
                            }

                            if (value.length != 6) {
                              return 'OTP must be 6 digits';
                            }

                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: PrimaryButton(
                          onPressed: isLoading ? null : verifyOTP,
                          text: AppLocalizations.of(context)!.verify,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: SecondaryButton(
                          onPressed: isLoading
                              ? null
                              : context.read<AuthCubit>().createScreen,
                          text: AppLocalizations.of(context)!.cancel,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (isLoading == true)
            Positioned.fill(
              child: Container(
                color: Colors.black45,
                child:  Center(
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 8),
                      Text(AppLocalizations.of(context)!.verify),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
