// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class TextLabelL2Info extends StatelessWidget {
  final int? maxLines;
  final String text;
  final bool overflow;
  final Color? color;
  final TextAlign? textAlign;
  final bool dropShadow;
  final bool hasUderline;

  const TextLabelL2Info({
    super.key,
    this.maxLines,
    required this.text,
    this.overflow = false,
    this.color,
    this.textAlign,
    this.dropShadow = false,
    this.hasUderline = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextDefault(
      text: text,
      textStyle: Style.b1(color: ColorToken.info),
      overflow: overflow,
      maxLines: maxLines,
      textAlign: textAlign,
      dropShadow: dropShadow,
      decoration: hasUderline ? TextDecoration.underline : TextDecoration.none,
      decorationColor: ColorToken.info,
      decorationThickness: 1,
    );
  }
}
