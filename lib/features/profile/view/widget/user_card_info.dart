import 'package:fixnear/features/profile/view/widget/custom_rating_widget.dart';
import 'package:flutter/material.dart';

class UserCardInfo extends StatelessWidget {
  const UserCardInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 50,

          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
        const SizedBox(width: 10),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Omar Khodja ', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 5),
            Text(
              'Mobile Repair',
              style: Theme.of(context).textTheme.bodyMedium!
                  .copyWith(color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(height: 5),
            const CustomRatingWidget(),
          ],
        ),
      ],
    );
  }
}
