import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:modern_date_picker/modern_date_picker.dart';

void main() {
  test('CustomDatePickerTheme light preset has correct colors', () {
    final theme = CustomDatePickerTheme.light;
    expect(theme.backgroundColor, const Color(0xFFFFFFFF));
    expect(theme.accentColor, const Color(0xFF3B82F6));
  });

  test('CustomDatePickerTheme dark preset has correct colors', () {
    final theme = CustomDatePickerTheme.dark;
    expect(theme.backgroundColor, const Color(0xFF1E1E1E));
    expect(theme.accentColor, const Color(0xFF64B5F6));
  });

  test('CustomDatePickerTheme copyWith works correctly', () {
    final original = CustomDatePickerTheme.light;
    final modified = original.copyWith(accentColor: const Color(0xFFFF0000));

    expect(modified.accentColor, const Color(0xFFFF0000));
    expect(modified.backgroundColor, original.backgroundColor);
  });
}
