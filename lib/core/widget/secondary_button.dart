import 'package:flutter/material.dart';

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({super.key, required this.onPressed,required this.text , this.leadingicon, this.tailingicon});
  final VoidCallback? onPressed;
  final String text;
    final IconData? leadingicon;
  final IconData? tailingicon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white.withValues(alpha: 0.8),
          backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child:  Row(
          mainAxisAlignment: .center,
          children: [
            if (leadingicon != null) Icon(leadingicon, color: Colors.black),
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            if (tailingicon != null) const SizedBox(width: 8),
            if (tailingicon != null) Icon(tailingicon, color: Colors.black),
          ],
        ),
      ),
    );
  }
}
