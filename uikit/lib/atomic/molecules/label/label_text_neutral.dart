// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelTextNeutral extends StatelessWidget {
  final String text;
  final double? horizontalPadding;
  const LabelTextNeutral({
    super.key,
    required this.text,
    this.horizontalPadding,
  });

  @override
  Widget build(BuildContext context) {
    return LabelDefault(
        horizontalPadding: horizontalPadding,
        borderRadius: SizeToken.xxs,
        text: TextLabelL6Dark(text: text),
        color: ColorToken.neutral);
  }
}
