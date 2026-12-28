import 'package:fixnear/core/widget/custom_rating_widget.dart';
import 'package:fixnear/features/explore/controller/explore_cubit.dart';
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
    required this.distance,
  });
  final String name;
  final String? profileImage;
  final String subtitle;
  final int rating;
  final int verified;
  final String distance;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 30,

          backgroundColor: Theme.of(context).colorScheme.secondary,
          backgroundImage: profileImage != null && profileImage != ""
              ? NetworkImage(profileImage!)
              : null,
          child: profileImage == null || profileImage!.isEmpty
              ? Text(
                  name.trim().isNotEmpty
                      ? name
                            .trim()
                            .substring(0, name.trim().length >= 2 ? 2 : 1)
                            .toUpperCase()
                      : "?",
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                )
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
                        ? AppLocalizations.of(context)!.shop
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
                  Text("$distance ${AppLocalizations.of(context)!.away}"),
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
