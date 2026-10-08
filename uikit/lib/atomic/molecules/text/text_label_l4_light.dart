// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class TextLabelL4Light extends StatelessWidget {
  final int? maxLines;
  final String text;
  final bool overflow;
  final Color? color;
  final bool dropShadow;
  final TextAlign? textAlign;
  final Color? dropShadowColor;

  const TextLabelL4Light({
    super.key,
    this.maxLines,
    required this.text,
    this.overflow = false,
    this.color,
    this.dropShadow = false,
    this.textAlign,
    this.dropShadowColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextDefault(
      text: text,
      textStyle: Style.l4(color: ColorToken.light),
      overflow: overflow,
      maxLines: maxLines,
      dropShadow: dropShadow,
      textAlign: textAlign,
      dropShadowColor: dropShadowColor,
    );
  }
}
