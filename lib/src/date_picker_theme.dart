import 'package:flutter/material.dart';

/// Theme configuration for custom date picker widgets.
class CustomDatePickerTheme {
  /// Background color of the dialog.
  final Color backgroundColor;

  /// Primary text color.
  final Color textColor;

  /// Muted/secondary text color.
  final Color mutedColor;

  /// Accent color for selected items.
  final Color accentColor;

  /// Hover/highlight color.
  final Color hoverColor;

  const CustomDatePickerTheme({
    required this.backgroundColor,
    required this.textColor,
    required this.mutedColor,
    required this.accentColor,
    required this.hoverColor,
  });

  /// Light theme preset.
  static const CustomDatePickerTheme light = CustomDatePickerTheme(
    backgroundColor: Colors.white,
    textColor: Color(0xFF1F2937),
    mutedColor: Color(0xFF9CA3AF),
    accentColor: Color(0xFF3B82F6),
    hoverColor: Color(0xFFF5F5F5),
  );

  /// Dark theme preset.
  static const CustomDatePickerTheme dark = CustomDatePickerTheme(
    backgroundColor: Color(0xFF1E1E1E),
    textColor: Color(0xFFE0E0E0),
    mutedColor: Color(0xFF757575),
    accentColor: Color(0xFF64B5F6),
    hoverColor: Color(0xFF2D2D2D),
  );

  /// Create theme from brightness.
  factory CustomDatePickerTheme.fromBrightness(Brightness brightness) {
    return brightness == Brightness.dark ? dark : light;
  }

  /// Create a copy with modified values.
  CustomDatePickerTheme copyWith({
    Color? backgroundColor,
    Color? textColor,
    Color? mutedColor,
    Color? accentColor,
    Color? hoverColor,
  }) {
    return CustomDatePickerTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
      mutedColor: mutedColor ?? this.mutedColor,
      accentColor: accentColor ?? this.accentColor,
      hoverColor: hoverColor ?? this.hoverColor,
    );
  }
}
