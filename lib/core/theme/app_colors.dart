import 'package:flutter/material.dart';

/// Original color palette for TypingMaster Pro.
///
/// Deliberately not a copy of any commercial typing tool's branding —
/// built around a slate/teal pairing distinct from common competitors'
/// blue/orange schemes.
class AppColors {
  AppColors._();

  static const Color seed = Color(0xFF0F766E); // teal-700

  static const Color success = Color(0xFF16A34A);
  static const Color error = Color(0xFFDC2626);
  static const Color warning = Color(0xFFD97706);

  // Typing feedback colors
  static const Color charCorrect = Color(0xFF16A34A);
  static const Color charIncorrect = Color(0xFFDC2626);
  static const Color charPending = Color(0xFF94A3B8);
  static const Color charCursorBg = Color(0xFFCFFAFE);
}
