import 'package:fixnear/features/profile/view/widget/custom_rating_widget.dart';
import 'package:flutter/material.dart';

class ShopeCardInfo extends StatelessWidget {
  const ShopeCardInfo({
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
          radius: 50,

          backgroundColor: Theme.of(context).colorScheme.surface,
          backgroundImage: profileImage != null
              ? NetworkImage(profileImage!)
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
            if (rating != 0)
              CustomRatingWidget(ratingStare: rating, verified: verified),
          ],
        ),
      ],
    );
  }
}
