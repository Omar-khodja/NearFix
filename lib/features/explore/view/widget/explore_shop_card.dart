import 'package:fixnear/features/explore/controler/explore_cubit.dart';
import 'package:fixnear/features/profile/view/widget/custom_rating_widget.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExploreShopCard extends StatelessWidget {
  const ExploreShopCard({
    super.key,
    required this.name,
    required this.profileImage,
    required this.subtitle,
    required this.rating,
    required this.verified,
    required this.distence,
  });
  final String name;
  final String? profileImage;
  final String subtitle;
  final int rating;
  final int verified;
  final String distence;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 30,

          backgroundColor: Theme.of(context).colorScheme.surface,
          backgroundImage: profileImage != null && profileImage != ""
              ? NetworkImage(profileImage!)
              : null,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(name, style: Theme.of(context).textTheme.titleLarge),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      context.read<ExploreCubit>().emptySelectedShop();
                    },
                    icon: const Icon(
                      Icons.highlight_remove_rounded,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  Text(
                    subtitle == "Shop"
                        ? AppLocalizations.of(context)!.shope
                        : AppLocalizations.of(context)!.mobileRepair,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Icon(
                    Icons.circle,
                    size: 8,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  const SizedBox(width: 5),
                  Text("$distence away"),
                ],
              ),
              const SizedBox(height: 5),
              if (rating != 0)
                CustomRatingWidget(ratingStare: rating, verified: verified),
            ],
          ),
        ),
      ],
    );
  }
}
