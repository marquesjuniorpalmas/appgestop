// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class IconLargeLigth extends StatelessWidget {
  final void Function()? onTap;
  final String icon;
  final bool? isBackgroundColor;
  final bool? isNarrow;
  final double? padding;
  final String? count;
  final double? borderRadius;
  final Color? backgroundColor;
  final String? messageTootip;
  final Color? colorIcon;

  const IconLargeLigth({
    super.key,
    this.onTap,
    required this.icon,
    this.isBackgroundColor = false,
    this.isNarrow = false,
    this.padding,
    this.count,
    this.borderRadius,
    this.backgroundColor,
    this.messageTootip,
    this.colorIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconDefault(
          messageTootip: messageTootip,
          padding: padding ?? (isNarrow != false ? SizeToken.sm : SizeToken.md),
          onTap: onTap,
          icon: icon,
          height: 19,
          isBackgroundColor: isBackgroundColor,
          backgroundColor: isBackgroundColor == true
              ? backgroundColor ?? ColorToken.info
              : null,
          colorIcon: colorIcon?? ColorToken.light,
          borderRadius: borderRadius,
        ),
        Positioned(
          top: 0,
          right: 7,
          child: count != null
              ? TextLabelL5Info(text: count.toString())
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
