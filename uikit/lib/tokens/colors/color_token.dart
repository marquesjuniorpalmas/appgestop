import 'package:flutter/material.dart';

final class ColorToken {
  static const Color light = Color(0xffffffff);
  static const Color neutral = Color(0xfffaf8f5);
  static const Color danger = Color(0xffe84138);
  static const Color semiDanger = Color(0xfffef1f2);
  static const Color dark = Color(0xff0f0f0f);
  static const Color semiDark = Color(0xff9e968f);
  static const Color info = Color(0xfffc7a01);
  static const Color semiInfo = Color(0xfffff3e8);
  static const Color success = Color(0xff029101);
  static const Color semiSuccess = Color(0xffe8f7e4);
  static const Color primary = Color(0xff0074f0);
  static const Color primaryDark = Color(0xff0033A0);
  static const Color semiPrimary = Color(0xffdeeefe);
  static const Color secundary = Color(0xff8d27f8);
  static const Color semiSecundary = Color(0xfff1ebfd);
  static const Color warning = Color(0xfff9aa12);
  static const Color semiWarning = Color(0xfffef7e7);
  static const Color transparent = Colors.transparent;

  static String colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).padLeft(6, '0').toUpperCase().substring(2)}';
  }
}
