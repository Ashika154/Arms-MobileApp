import 'package:flutter/material.dart';

class AppColors{
  static const Color primary = Color(0xFF1B5E20);
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF003300);

  // Each role has different color
  static const Color adminColor = Color(0xFF1565C0);    // Blue for APCCF
  static const Color circleColor = Color(0xFF6A1B9A);   // Purple for Circle
  static const Color divisionColor = Color(0xFF00695C); // Teal for Division

  // Arm status colors
  static const Color available = Color(0xFF2E7D32);  // Green = available
  static const Color allotted = Color(0xFFE65100);   // Orange = allotted

  // Background colors
  static const Color background = Color(0xFFF5F5F5); // Light grey background
  static const Color surface = Color(0xFFFFFFFF);    // White for cards

  // Text colors
  static const Color textPrimary = Color(0xFF212121);   // Dark text
  static const Color textSecondary = Color(0xFF757575); // Grey text
  static const Color textHint = Color(0xFFBDBDBD);      // Light grey hint

  // Other
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);
  static const Color error = Color(0xFFC62828); // Red for errors
  static const Color accent = Color(0xFFFF8F00);
}
