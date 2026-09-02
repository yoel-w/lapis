import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/utils/color_hex.dart';

void main() {
  test('colorToHex produces a lowercase #RRGGBB string', () {
    expect(colorToHex(Colors.black), '#000000');
    expect(colorToHex(Colors.white), '#ffffff');
    expect(colorToHex(const Color(0xFF3E63DD)), '#3e63dd');
  });

  test('colorFromHex parses a #RRGGBB string back to the same color', () {
    expect(colorFromHex('#3e63dd'), const Color(0xFF3E63DD));
    expect(colorFromHex('#000000'), Colors.black);
  });

  test('colorFromHex returns null for invalid or missing input', () {
    expect(colorFromHex(null), isNull);
    expect(colorFromHex('not a color'), isNull);
    expect(colorFromHex('3e63dd'), isNull); // missing leading '#'
  });

  test('round-trips through hex without losing color', () {
    const original = Color(0xFFD64545);
    expect(colorFromHex(colorToHex(original)), original);
  });
}
