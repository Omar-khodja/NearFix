import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/features/Auth/controler/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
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
