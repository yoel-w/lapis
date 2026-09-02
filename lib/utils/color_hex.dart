import 'package:flutter/material.dart';

/// Converts a [Color] to the `#RRGGBB` hex string flutter_quill's color
/// attribute expects.
String colorToHex(Color color) {
  final rgb = color.toARGB32() & 0xFFFFFF;
  return '#${rgb.toRadixString(16).padLeft(6, '0')}';
}

/// Parses a `#RRGGBB` (or `#AARRGGBB`) hex string back into a [Color], or
/// returns null if it isn't a recognizable hex color.
Color? colorFromHex(String? hex) {
  if (hex == null || !hex.startsWith('#')) return null;
  var digits = hex.substring(1);
  if (digits.length == 6) digits = 'ff$digits';
  final value = int.tryParse(digits, radix: 16);
  if (value == null) return null;
  return Color(value);
}

/// The factory-default quick font colors, used to seed a new database and
/// as a fallback before the saved palette has loaded.
const defaultQuickFontColors = <Color>[
  Colors.black,
  Color(0xFF3E63DD),
  Color(0xFFD64545),
  Color(0xFF2E9E5B),
  Color(0xFFE0902C),
];

final defaultQuickFontColorHexes =
    defaultQuickFontColors.map(colorToHex).toList(growable: false);
