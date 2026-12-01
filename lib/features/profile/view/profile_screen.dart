import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/features/Auth/controler/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: PrimaryButton(
        onPressed: () {
          context.read<AuthCubit>().singOut();
        },
        text: "logOut",
      ),
    );
  }
}
