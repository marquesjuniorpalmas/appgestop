// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelDefault extends StatelessWidget {
  final Widget text;
  final Color color;
  const LabelDefault({
    super.key,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(
          vertical: SizeToken.xxs,
          horizontal: SizeToken.xs,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(SizeToken.md),
        ),
        alignment: Alignment.center,
        child: text);
  }
}
