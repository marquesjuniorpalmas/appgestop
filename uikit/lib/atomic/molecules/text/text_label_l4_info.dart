// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class TextLabelL4Info extends StatelessWidget {
  final int? maxLines;
  final String text;
  final bool overflow;
  final Color? color;
  final bool dropShadow;
  final TextAlign? textAlign;
  const TextLabelL4Info({
    super.key,
    this.maxLines,
    required this.text,
    this.overflow = false,
    this.color,
    this.dropShadow = false,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return TextDefault(
      text: text,
      textStyle:  Style.l4(color: ColorToken.info),
      overflow: overflow,
      maxLines: maxLines,
      dropShadow: dropShadow,
      textAlign: textAlign,
    );
  }
}
