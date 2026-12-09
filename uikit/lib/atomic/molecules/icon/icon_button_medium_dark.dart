// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class IconButtonMediumDark extends StatelessWidget {
  final void Function()? onTap;
  final String icon;
  final bool isBackgroundColor;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? colorIcon;
  final String? messageTootip;
  final int? durationTootip;

  const IconButtonMediumDark({
    super.key,
    this.onTap,
    required this.icon,
    this.isBackgroundColor = true,
    this.borderRadius,
    this.backgroundColor,
    this.colorIcon,
    this.messageTootip,
    this.durationTootip,
  });

  @override
  Widget build(BuildContext context) {
    return IconDefault(
      messageTootip: messageTootip,
      durationTootip: durationTootip,
      padding: SizeToken.sm,
      onTap: onTap,
      isBackgroundColor: isBackgroundColor,
      icon: icon,
      height: 13,
      backgroundColor: backgroundColor,
      colorIcon: colorIcon ?? ColorToken.dark,
      borderRadius: borderRadius,
    );
  }
}
