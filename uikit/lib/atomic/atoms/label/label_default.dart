// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelDefault extends StatelessWidget {
  final Widget text;
  final Color color;
  final double? borderRadius;
  final double? verticalPadding;
  final double? horizontalPadding;
  const LabelDefault({
    super.key,
    required this.text,
    required this.color,
    this.borderRadius,
    this.verticalPadding,
    this.horizontalPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        padding:  EdgeInsets.symmetric(
          vertical: verticalPadding?? SizeToken.xxs,
          horizontal: horizontalPadding?? SizeToken.xs,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(borderRadius ?? SizeToken.md),
        ),
        alignment: Alignment.center,
        child: text);
  }
}
