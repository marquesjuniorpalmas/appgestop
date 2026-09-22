// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class IconLargeSemiDark extends StatelessWidget {
  final void Function()? onTap;
  final String icon;
  final bool? isBackgroundColor;
  final double? padding;
  final String? messageTootip;
  final int? durationTootip;

  const IconLargeSemiDark({
    super.key,
    this.onTap,
    required this.icon,
    this.isBackgroundColor = false,
    this.padding,
    this.messageTootip,
    this.durationTootip = 5,
  });

  @override
  Widget build(BuildContext context) {
    return IconDefault(
      messageTootip: messageTootip,
      durationTootip: durationTootip,
      padding: padding ?? SizeToken.md,
      onTap: onTap,
      icon: icon,
      height: 15,
      isBackgroundColor: isBackgroundColor,
      colorIcon: ColorToken.semiDark,
    );
  }
}
