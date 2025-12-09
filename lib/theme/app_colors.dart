import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF00BFFF); // Deep Sky Blue / Electric Blue
  static const Color secondary = Color(0xFF007BFF); // Electric Blue
  static const Color text = Color(0xFFE0E6EB);
  static const Color textHover = Color(0xFF00BFFF);
  static const Color buttonText = Color(0xFF000000);
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF000000), // Black
      Color(0xFF001F3F), // Deep Blue
      Color(0xFF007BFF), // Electric Blue
    ],
    stops: [0.0, 0.4, 1.0],
  );
}
