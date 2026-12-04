import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CustomRatingWidget extends StatelessWidget {
  const CustomRatingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text("3", style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(width: 5),
        RatingBar.builder(
          initialRating: 3,
          minRating: 1,
          itemCount: 5,
          itemSize: 20,
          itemBuilder: (context, _) =>
              Icon(Icons.star, color: Theme.of(context).colorScheme.primary),
          onRatingUpdate: (value) {},
        ),
        const SizedBox(width: 5),
        Text("(215 verified)", style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
