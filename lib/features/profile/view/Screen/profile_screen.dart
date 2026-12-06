import 'package:fixnear/core/controler/auth%20cubit/auth_cubit.dart';
import 'package:fixnear/core/controler/auth%20cubit/auth_cubit_state.dart';
import 'package:fixnear/core/controler/language%20cubit/language_cubit.dart';
import 'package:fixnear/core/controler/theme%20cubit/theme_cubit.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/profile/view/widget/custom_expended_tail.dart';
import 'package:fixnear/features/profile/view/widget/custom_listtail_card.dart';
import 'package:fixnear/features/profile/view/widget/section_title_widget.dart';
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
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: ListView(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainer,
              borderRadius: const BorderRadius.all(Radius.circular(20)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: .start,
                children: [
                  BlocBuilder<AuthCubit, AuthCubitState>(
                    builder: (context, state) {
                      if (state is AuthenticatedState) {
                        return UserCardInfo(
                          name: state.user.fullName,
                          profileImage: state.user.profileUrl,
                          subtitle: state.user.userType,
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
                  const SizedBox(height: 10),

                  CustomListtailCard(
                    title: AppLocalizations.of(context)!.editProfile,
                    leadingIcon: Icons.edit,
                    trailingIcon: Icons.arrow_forward_ios,
                  ),
                  CustomListtailCard(
                    title: AppLocalizations.of(context)!.phoneNumber,
                    subtitle: '+213 557982512',
                    leadingIcon: Icons.phone,
                  ),
                  SectionTitleWidget(
                    title: AppLocalizations.of(context)!.preferences,
                  ),
                  CustomExpendedTail(
                    title: AppLocalizations.of(context)!.settings,
                    leadingIcon: Icons.settings,
                    children: const [
                      CustomListtailCard(
                        title: 'Change Password',
                        leadingIcon: Icons.lock,
                        trailingIcon: Icons.arrow_forward_ios,
                      ),
                      CustomListtailCard(
                        title: 'Notification Settings',
                        leadingIcon: Icons.notifications,
                        trailingIcon: Icons.arrow_forward_ios,
                        
                      ),
                    ],
                  ),
                  BlocBuilder<ThemeCubit, ThemeMode>(
                    builder: (context, state) {
                      return CustomExpendedTail(
                        title: AppLocalizations.of(context)!.appearance,
                        leadingIcon: Icons.color_lens,
                 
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
                            title: AppLocalizations.of(context)!.lightMode,
                            trailingIcon: state == ThemeMode.light
                                ? Icons.check
                                : null,
                          ),
                        ],
                      );
                    },
                  ),
                  BlocBuilder<LanguageCubit, Locale>(
                    builder: (context, locale) => CustomExpendedTail(
                      title: AppLocalizations.of(context)!.language,
                      leadingIcon: Icons.translate,
                      children: [
                        CustomListtailCard(
                          title: AppLocalizations.of(context)!.english,
                          trailingIcon: locale == const Locale('en')
                              ? Icons.check
                              : null,
                          onTap: () {
                            context.read<LanguageCubit>().changeLanguage('en');
                          },
                        ),
                        const SizedBox(height: 10),
                        CustomListtailCard(
                          title: AppLocalizations.of(context)!.arabic,
                          trailingIcon: locale == const Locale('ar')
                              ? Icons.check
                              : null,
                          onTap: () {
                            context.read<LanguageCubit>().changeLanguage('ar');
                          },
                        ),
                      ],
                    ),
                  ),
                  SectionTitleWidget(
                    title: AppLocalizations.of(context)!.support,
                  ),
                  CustomListtailCard(
                    title: AppLocalizations.of(context)!.helpeCenter,

                    leadingIcon: Icons.question_mark_rounded,
                    trailingIcon: Icons.arrow_forward_ios_rounded,
                  ),
                  CustomListtailCard(
                    title: AppLocalizations.of(context)!.privacyPolicy,
                    trailingIcon: Icons.arrow_forward_ios_rounded,

                    leadingIcon: Icons.shield,
                  ),
                
                ],
              ),
            ),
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
