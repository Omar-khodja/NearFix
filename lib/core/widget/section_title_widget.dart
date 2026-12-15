import 'package:flutter/material.dart';

class SectionTitleWidget extends StatelessWidget {
  const SectionTitleWidget({super.key,required this.title});
final String title;
  @override
  Widget build(BuildContext context) {
    return    Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium!
                          .copyWith(fontWeight: .w300),
                    ),
                  );
  }
}