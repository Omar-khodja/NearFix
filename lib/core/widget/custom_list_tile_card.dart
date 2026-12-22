import 'package:flutter/material.dart';

class CustomListTileCard extends StatelessWidget {
  const CustomListTileCard({
    super.key,
    required this.title,
    this.onTap,
    this.subtitle,
    this.leadingIcon,
    this.trailingIcon,
    this.subtitileColor,
    this.smalTitle = false,
    this.backgroundColor
  });
  final String title;
  final String? subtitle;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final VoidCallback? onTap;
  final Color? subtitileColor;
  final bool smalTitle;
  final Color? backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor ?? Theme.of(context).colorScheme.surface,
      child: ListTile(
        onTap: onTap,
        leading: leadingIcon != null
            ? Icon(leadingIcon, color: Theme.of(context).colorScheme.primary)
            : null,
        title: smalTitle
            ? Text(
                title,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface
                      .withValues(alpha: .8),
                ),
              )
            : Text(
                title,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface
                      .withValues(alpha: .8),
                ),
              ),
        subtitle: subtitle != null
            ? Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium)
            : null,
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
