import 'package:fixnear/core/controler/auth%20cubit/auth_cubit.dart';
import 'package:fixnear/core/controler/auth%20cubit/auth_cubit_state.dart';
import 'package:fixnear/core/controler/language%20cubit/language_cubit.dart';
import 'package:fixnear/core/controler/theme%20cubit/theme_cubit.dart';
import 'package:fixnear/core/models/user_model.dart';
import 'package:fixnear/core/widget/custom_edite_text.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/core/widget/custom_expended_tail.dart';
import 'package:fixnear/core/widget/custom_listtail_card.dart';
import 'package:fixnear/core/widget/section_title_widget.dart';
import 'package:fixnear/features/profile/view/widget/user_card_info.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? nameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppLocalizations.of(context)!.nameIsRequired;
    }

    return null;
  }

  void saveChanges(UserModel user) {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().saveChanges(
        user.copyWith(fullName: _nameController.text),
      );
    }
    Navigator.of(context).pop();
  }

  Future<void> showEditeProfile(BuildContext context, UserModel user) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      sheetAnimationStyle: const AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 300),
      ),
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 12,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 48,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.outline
                            .withValues(alpha: .3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Text(
                      AppLocalizations.of(context)!.editProfile,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),

                    const SizedBox(height: 32),

                    CustomEditeText(
                      conteoller: _nameController,
                      text: user.fullName,
                      icon: Icons.person_2_outlined,
                      validator: (value) => nameValidator(value),
                    ),

                    const SizedBox(height: 16),

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      child: PrimaryButton(
                        onPressed: () => saveChanges(user),
                        text: AppLocalizations.of(context)!.saveChanges,
                        tailingicon: Icons.add,
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: SecondaryButton(
                        borderColor: Colors.transparent,
                        onPressed: () => Navigator.of(context).pop(),
                        text: AppLocalizations.of(context)!.cancel,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView(
        children: [
          Column(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: .start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Theme.of(context).colorScheme.surfaceContainer,
                    ),
                    child: BlocBuilder<AuthCubit, AuthCubitState>(
                      builder: (context, state) {
                        if (state is AuthenticatedState) {
                          return Column(
                            children: [
                              UserCardInfo(
                                name: state.user.fullName,
                                profileImage: state.user.profileUrl,
                                subtitle: state.user.userType,
                              ),

                              const SizedBox(height: 10),

                              CustomListtailCard(
                                title: AppLocalizations.of(context)!
                                    .editProfile,
                                leadingIcon: Icons.edit_outlined,
                                trailingIcon: Icons.arrow_forward_ios,
                                onTap: () =>
                                    showEditeProfile(context, state.user),
                              ),

                              CustomListtailCard(
                                title: AppLocalizations.of(context)!
                                    .phoneNumber,
                                subtitle: state.user.phoneNumber,
                                leadingIcon: Icons.phone_outlined,
                              ),
                            ],
                          );
                        }

                        return const Skeletonizer(
                          child: UserCardInfo(
                            name: "fullName",
                            profileImage: null,
                            subtitle: "userType",
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 8),

                  SectionTitleWidget(
                    title: AppLocalizations.of(context)!.preferences,
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Theme.of(context).colorScheme.surfaceContainer,
                    ),
                    child: Column(
                      children: [
                        CustomExpendedTail(
                          title: AppLocalizations.of(context)!.settings,
                          leadingIcon: Icons.settings_outlined,
                          children: const [
                            CustomListtailCard(
                              title: 'Change Password',
                              leadingIcon: Icons.lock_outline,
                              trailingIcon: Icons.arrow_forward_ios,
                            ),
                            CustomListtailCard(
                              title: 'Notification Settings',
                              leadingIcon: Icons.notifications_outlined,
                              trailingIcon: Icons.arrow_forward_ios,
                            ),
                          ],
                        ),
                        BlocBuilder<ThemeCubit, ThemeMode>(
                          builder: (context, state) {
                            return CustomExpendedTail(
                              title: AppLocalizations.of(context)!.appearance,
                              leadingIcon: Icons.color_lens_outlined,

                              children: [
                                CustomListtailCard(
                                  onTap: () =>
                                      context.read<ThemeCubit>().toggleTheme(),
                                  title: AppLocalizations.of(context)!.darkMode,
                                  trailingIcon: state == ThemeMode.dark
                                      ? Icons.check
                                      : null,
                                ),
                                const SizedBox(height: 10),
                                CustomListtailCard(
                                  onTap: () =>
                                      context.read<ThemeCubit>().toggleTheme(),
                                  title: AppLocalizations.of(context)!
                                      .lightMode,
                                  trailingIcon: state == ThemeMode.light
                                      ? Icons.check_outlined
                                      : null,
                                ),
                              ],
                            );
                          },
                        ),
                        BlocBuilder<LanguageCubit, Locale>(
                          builder: (context, locale) => CustomExpendedTail(
                            title: AppLocalizations.of(context)!.language,
                            leadingIcon: Icons.translate_outlined,
                            children: [
                              CustomListtailCard(
                                title: AppLocalizations.of(context)!.english,
                                trailingIcon: locale == const Locale('en')
                                    ? Icons.check
                                    : null,
                                onTap: () {
                                  context.read<LanguageCubit>().changeLanguage(
                                    'en',
                                  );
                                },
                              ),
                              const SizedBox(height: 10),
                              CustomListtailCard(
                                title: AppLocalizations.of(context)!.arabic,
                                trailingIcon: locale == const Locale('ar')
                                    ? Icons.check_outlined
                                    : null,
                                onTap: () {
                                  context.read<LanguageCubit>().changeLanguage(
                                    'ar',
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SectionTitleWidget(
                    title: AppLocalizations.of(context)!.support,
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Theme.of(context).colorScheme.surfaceContainer,
                    ),
                    child: Column(
                      children: [
                        CustomListtailCard(
                          title: AppLocalizations.of(context)!.helpeCenter,

                          leadingIcon: Icons.question_mark_rounded,
                          trailingIcon: Icons.arrow_forward_ios_rounded,
                        ),
                        CustomListtailCard(
                          title: AppLocalizations.of(context)!.privacyPolicy,
                          trailingIcon: Icons.arrow_forward_ios_rounded,

                          leadingIcon: Icons.shield_outlined,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            text: AppLocalizations.of(context)!.singOut,
            onPressed: () => context.read<AuthCubit>().singOut(),
            tailingicon: Icons.logout,
            borderColor: Colors.redAccent,
            tailingiconColor: Colors.redAccent,
            textColor: Colors.redAccent,
          ),
        ],
      ),
    );
  }
}
