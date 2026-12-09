// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ButtonSmallDark extends StatelessWidget {
  final String text;
  final bool isLoading;
  final bool isActive;
  final String? icon;
  final Color? backgroundColor;
  final void Function()? onPressed;
  final double? borderRadius;
  final Color? colorText;
  const ButtonSmallDark({
    super.key,
    required this.text,
    this.isLoading = false,
    this.isActive = true,
    this.icon,
    this.backgroundColor,
    this.onPressed,
    this.borderRadius,
    this.colorText,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonDefault(
      icon: icon != null
          ? IconLargeLigth(
              icon: icon!,
              isBackgroundColor: false,
              padding: 0,
              colorIcon: colorText,
            )
          : null,
      borderRadius: borderRadius ?? SizeToken.md,
      padding: const EdgeInsets.symmetric(
          horizontal: SizeToken.lg, vertical: SizeToken.sm),
      backgroundColor:
          backgroundColor ?? (isActive ? ColorToken.dark : ColorToken.semiDark),
      onPressed: (isLoading || !isActive) ? null : onPressed,
      child: isLoading
          ? SizedBox(
              height: SizeToken.lg,
              width: SizeToken.lg,
              child: CircularProgressIndicator(
                color: colorText?? ColorToken.light,
              ),
            )
          : TextLabelL2Light(text: text, color: colorText,),
    );
  }
}
