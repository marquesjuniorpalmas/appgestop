// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelTextWarning extends StatelessWidget {
  final String text;
  final double? horizontalPadding;
  const LabelTextWarning({
    super.key,
    required this.text,
    this.horizontalPadding,
  });

  @override
  Widget build(BuildContext context) {
    return LabelDefault(
        horizontalPadding: horizontalPadding,
        borderRadius: SizeToken.xxs,
        text: TextLabelL6Warning(text: text),
        color: ColorToken.semiWarning);
  }
}
