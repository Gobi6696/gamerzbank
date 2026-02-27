import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF0F0F0F);
  static const Color primary = Color(0xFFDFC55C);
  static const Color secondary = Color(0xFF1E1E1E);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.grey;
  static const Color error = Colors.redAccent;
  static const Color success = Colors.greenAccent;

  static const Gradient primaryGradient = LinearGradient(
    colors: [Color(0xFFDFC55C), Color(0xFFA89A5F)],
    begin: Alignment.centerRight,
    end: Alignment.centerLeft,
  );
}
