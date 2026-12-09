// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelSmallIcon extends StatelessWidget {
  final Color backgroundColor;
  final Widget icon;
  const LabelSmallIcon({
    super.key,
    required this.backgroundColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(SizeToken.xxs),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(SizeToken.xxs),
        color: backgroundColor,
      ),
      child: icon,
    );
  }
}
