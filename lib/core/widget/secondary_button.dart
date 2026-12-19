import 'package:flutter/material.dart';

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.leadingicon,
    this.tailingicon,
    this.leadingiconColor,
    this.tailingiconColor,
    this.borderColor,
    this.textColor,
    this.backgroundColor
  });
  final VoidCallback? onPressed;
  final String text;
  final Color? textColor;
  final IconData? leadingicon;
  final IconData? tailingicon;
  final Color? tailingiconColor;
  final Color? leadingiconColor;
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
              if (leadingicon != null)
                Icon(
                  leadingicon,
                  color:
                      leadingiconColor ?? Theme.of(context).colorScheme.primary,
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
              if (tailingicon != null) const SizedBox(width: 8),
              if (tailingicon != null)
                Icon(
                  tailingicon,
                  color:
                      tailingiconColor ?? Theme.of(context).colorScheme.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
