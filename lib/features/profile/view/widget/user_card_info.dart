import 'package:flutter/material.dart';

class UserCardInfo extends StatelessWidget {
  const UserCardInfo({
    super.key,
    required this.name,
    required this.profileImage,
    required this.subtitle,
  });
  final String name;
  final String? profileImage;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.secondary,
          radius: 50,
          backgroundImage: profileImage != null && profileImage!.isNotEmpty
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
          ],
        ),
      ],
    );
  }
}
