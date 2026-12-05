import 'package:flutter/material.dart';

class CustomEditeText extends StatelessWidget {
  const CustomEditeText({
    super.key,
    required this.conteoller,
    required this.text,
    required this.icon,
    required this.validator,
  });
  final TextEditingController conteoller;
  final String text;
  final IconData icon;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: TextFormField(
        controller: conteoller,
        decoration: InputDecoration(
          filled: true,
          hintText: text,
          hintStyle: TextStyle(color: Colors.grey.shade500),
          fillColor: Theme.of(context).colorScheme.surfaceContainer
              .withValues(alpha: 0.8),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          prefixIcon: Icon(icon),
          focusColor: Theme.of(context).colorScheme.primary,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        validator: validator
        
      ),
    );
  }
}
