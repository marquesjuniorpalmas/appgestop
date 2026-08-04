// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class IconLargeSuccess extends StatelessWidget {
  final void Function()? onTap;
  final String icon;
  final bool? isBackgroundColor;
  final double? padding;
  const IconLargeSuccess({
    super.key,
    this.onTap,
    required this.icon,
    this.isBackgroundColor = false,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return IconDefault(
      padding: padding ?? SizeToken.md,
      onTap: onTap,
      icon: icon,
      height: 15,
      isBackgroundColor: isBackgroundColor,
      colorIcon: ColorToken.success,
      backgroundColor:
          isBackgroundColor == true ? ColorToken.semiSuccess : null,
    );
  }
}
