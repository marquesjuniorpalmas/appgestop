// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class IconButtonLargeSuccess extends StatelessWidget {
  final void Function() onTap;
  final String icon;
  final bool? isBackgroundColor;
  final Color? backgroundColor;
  final int? number;
  const IconButtonLargeSuccess({
    super.key,
    required this.onTap,
    required this.icon,
    this.isBackgroundColor = true,
    this.backgroundColor,
    this.number = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconDefault(
          backgroundColor: backgroundColor,
          padding: SizeToken.md,
          onTap: onTap,
          isBackgroundColor: isBackgroundColor,
          icon: icon,
          height: 19,
          colorIcon: ColorToken.success,
        ),
        if (number != 0)
          Positioned(
            top: -2,
            right:  number! > 99 ? -13: number! > 9 ? -5 : 0,
            child: LabelNotification(
              number: number! < 100 ? number.toString() : "+99",
            ),
          )
      ],
    );
  }
}
