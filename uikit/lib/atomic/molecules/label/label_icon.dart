// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelIcon extends StatelessWidget {
  final Color backgroundColor;
  final Widget icon;
  const LabelIcon({
    super.key,
    required this.backgroundColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(SizeToken.xs),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(SizeToken.xs),
        color: backgroundColor,
      ),
      child: icon,
    );
  }
}
