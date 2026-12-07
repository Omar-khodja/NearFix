import 'package:flutter/material.dart';

class CustomListtailCard extends StatelessWidget {
  const CustomListtailCard({
    super.key,
    required this.title,
    this.onTap,
    this.subtitle,
    this.leadingIcon,
    this.trailingIcon,
    this.subtitileColor,
  });
  final String title;
  final String? subtitle;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final VoidCallback? onTap;
  final Color? subtitileColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: leadingIcon != null
            ? Icon(leadingIcon, color: Theme.of(context).colorScheme.primary)
            : null,
        title: Text(title),
        subtitle: subtitle != null ? Text(subtitle!) : null,
        subtitleTextStyle: subtitileColor != null
            ? TextStyle(color: subtitileColor)
            : null,
        trailing: trailingIcon != null
            ? Icon(trailingIcon, color: Theme.of(context).colorScheme.primary)
            : null,
      ),
    );
  }
}
