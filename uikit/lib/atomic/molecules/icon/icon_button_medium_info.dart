// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class IconButtonMediumInfo extends StatelessWidget {
  final void Function() onTap;
  final String icon;
  final bool isBackgroundColor;
  final double? borderRadius;
  const IconButtonMediumInfo({
    super.key,
    required this.onTap,
    required this.icon,
    this.isBackgroundColor = true,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return IconDefault(
      padding: SizeToken.sm,
      onTap: onTap,
      isBackgroundColor: isBackgroundColor,
      backgroundColor: ColorToken.semiInfo,
      icon: icon,
      height: 13,
      colorIcon: ColorToken.info,
      borderRadius: borderRadius,
    );
  }
}
