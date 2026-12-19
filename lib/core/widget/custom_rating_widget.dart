import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CustomRatingWidget extends StatelessWidget {
  const CustomRatingWidget({
    super.key,
    required this.ratingStare,
    required this.verified,
  });
  final int ratingStare;
  final int verified;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          ratingStare.toString(),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(width: 5),
        RatingBar.builder(
          initialRating: ratingStare.toDouble(),
          minRating: 1,
          itemCount: 5,
          itemSize: 20,
          itemBuilder: (context, _) =>
              const Icon(Icons.star, color: Colors.amber),
          onRatingUpdate: (value) {},
        ),
        const SizedBox(width: 5),
        Text(
          "($verified verified)",
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
