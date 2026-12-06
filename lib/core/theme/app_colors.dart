import 'package:flutter/material.dart';

class AppColorsDark {
  static const Color primary = Color(0xFF00E676);
  static const Color secondary = Color(0xFFB4CCB9);
  static const Color tertiary = Color(0xFFA4CDDD );
  static const Color neutral = Color(0xFF1C211E);
  static const Color background = Color(0xFF0F140C);
  static const Color white = Colors.white;
  static const Color error = Color(0xFFE53935);
}

class AppColorsLight {
  static const Color primary = Color(
    0xFF00C853,
  ); // deeper green, readable on light bg
  static const Color secondary = Color(0xFF059669); // darker emerald
  static const Color tertiary = Color(0xFF0091EA); // deeper blue

  static const Color neutral = Color(
    0xFFE6EEEA,
  ); // soft green-tinted grey (cards, surfaces)
  static const Color background = Color(
    0xFFF8FAF9,
  ); // off-white, easier on the eyes than pure white

  static const Color black = Colors.black; // foreground/text colour (see note)
  static const Color error = Color(0xFFD32F2F);
}
