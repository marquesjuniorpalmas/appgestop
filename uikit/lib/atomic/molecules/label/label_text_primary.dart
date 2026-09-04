// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelTextPrimary extends StatelessWidget {
  final String text;
  const LabelTextPrimary({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return LabelDefault(
        borderRadius: SizeToken.xxs,
        text: TextLabelL6Primary(text: text),
        color: ColorToken.semiPrimary);
  }
}
