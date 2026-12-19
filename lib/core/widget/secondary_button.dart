import 'package:flutter/material.dart';

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.leadingIcon,
    this.trailingicon,
    this.leadingIconColor,
    this.trailingiconColor,
    this.borderColor,
    this.textColor,
    this.backgroundColor,
  });
  final VoidCallback? onPressed;
  final String text;
  final Color? textColor;
  final IconData? leadingIcon;
  final IconData? trailingicon;
  final Color? trailingiconColor;
  final Color? leadingIconColor;
  final Color? borderColor;
  final Color? backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: SizedBox(
        height: 48,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            side: BorderSide(
              color: borderColor ?? Theme.of(context).colorScheme.onSurface,
              width: 1,
            ),
            backgroundColor:
                backgroundColor ?? Theme.of(context).colorScheme.surface,

            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18),
          ),
          child: Row(
            mainAxisAlignment: .center,
            children: [
              if (leadingIcon != null)
                Icon(
                  leadingIcon,
                  color:
                      leadingIconColor ?? Theme.of(context).colorScheme.primary,
                ),
              const SizedBox(width: 8),
              Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: textColor ?? Theme.of(context).colorScheme.onSurface,
                ),
              ),
              if (trailingicon != null) const SizedBox(width: 8),
              if (trailingicon != null)
                Icon(
                  trailingicon,
                  color:
                      trailingiconColor ??
                      Theme.of(context).colorScheme.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
