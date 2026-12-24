import 'package:fixnear/core/widget/custom_rating_widget.dart';
import 'package:flutter/material.dart';

class ShopCardInfo extends StatelessWidget {
  const ShopCardInfo({
    super.key,
    required this.name,
    required this.profileImage,
    required this.subtitle,
    required this.rating,
    required this.verified,
  });
  final String name;
  final String? profileImage;
  final String subtitle;
  final int rating;
  final int verified;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 40,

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
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium!
                  .copyWith(color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(height: 5),
            CustomRatingWidget(ratingStare: rating, verified: verified),
          ],
        ),
      ],
    );
  }
}
