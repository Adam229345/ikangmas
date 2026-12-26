import 'package:flutter/material.dart';

/// Colours sampled from the Figma exports.
class C {
  static const teal = Color(0xFF07838F);
  static const tealDark = Color(0xFF055E67);
  static const bg = Color(0xFFF2F8F4);
  static const ink = Color(0xFF1A2228);
  static const grey = Color(0xFF55615E);
  static const green = Color(0xFFDAEDCF);
  static const greenDone = Color(0xFFE5F2DF);
  static const greenTrack = Color(0xFFB5D29F);
  static const greenText = Color(0xFF2F6B2A);
  static const yellow = Color(0xFFFBE8AD);
  static const gold = Color(0xFFEDB52A);
  static const brown = Color(0xFF80500A);
  static const tank = Color(0xFFDDF1F0);
  static const mint = Color(0xFFE4F3F0);
  static const segment = Color(0xFFDFEAE4);
  static const handle = Color(0xFFB7C7BD);
  static const leaf = Color(0xFF83BC6F);
  static const barrier = Color(0x55101820);
}

TextStyle anton(double size, [Color color = C.ink, double height = 1.3]) =>
    TextStyle(fontFamily: 'Anton', fontSize: size, color: color, height: height);

TextStyle inter(double size,
    [Color color = C.ink,
      FontWeight weight = FontWeight.w400,
      double height = 1.25]) =>
    TextStyle(
        fontFamily: 'Inter',
        fontSize: size,
        color: color,
        fontWeight: weight,
        height: height);
