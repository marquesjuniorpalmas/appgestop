// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class TextLabelL6Dark extends StatelessWidget {
  final int? maxLines;
  final String text;
  final bool overflow;
  final Color? color;
  final bool isCenter;
  final bool dropShadow;
  final TextAlign? textAlign;
  final Color? dropShadowColor;

  const TextLabelL6Dark({
    super.key,
    this.maxLines,
    required this.text,
    this.overflow = false,
    this.color,
    this.isCenter = false,
    this.dropShadow = false,
    this.textAlign,
    this.dropShadowColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextDefault(
      text: text,
      textStyle: Style.l6(color: color ?? ColorToken.dark),
      overflow: overflow,
      maxLines: maxLines,
      dropShadow: dropShadow,
      textAlign: isCenter ? TextAlign.center : null,
      dropShadowColor: dropShadowColor,
    );
  }
}
