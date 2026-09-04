// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelTextInfo extends StatelessWidget {
  final String text;
  const LabelTextInfo({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return LabelDefault(
        borderRadius: SizeToken.xxs,
        text: TextLabelL6Info(text: text),
        color: ColorToken.semiInfo);
  }
}
