import 'package:flutter/material.dart';

const Color primaryColor = Color(0xFF5B3FD6);
const Color inkColor = Color(0xFF241B4B);
const Color correctColor = Color(0xFF1E9E63);
const Color wrongColor = Color(0xFFD93F5C);

const LinearGradient backgroundGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFF1ECFF), Color(0xFFFFF0F5), Color(0xFFE8F8F5)],
);

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: primaryColor, primary: primaryColor),
  scaffoldBackgroundColor: Colors.transparent,
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(54),
      textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  ),
);
