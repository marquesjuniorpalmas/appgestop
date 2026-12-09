// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ButtonCancel extends StatelessWidget {
  final String text;
  final String? icon;
  final Color? backgroundColor;
  final bool isDark;
  final bool isLoading;
  final void Function()? onPressed;
  const ButtonCancel({
    super.key,
    required this.text,
    this.icon,
    this.backgroundColor,
    this.isDark = false,
    required this.isLoading,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonDefault(
      padding: const EdgeInsets.symmetric(vertical: SizeToken.md),
      backgroundColor:
          backgroundColor ?? (isDark ? ColorToken.dark : ColorToken.neutral),
      onPressed: onPressed,
      icon: icon != null
          ? IconMediumDark(
              icon: icon!,
              isBackgroundColor: false,
              padding: 0,
            )
          : null,
      child: isLoading
          ? SizedBox(
              height: SizeToken.md,
              width: SizeToken.md,
              child: CircularProgressIndicator(
                color: isDark ? ColorToken.light : ColorToken.dark,
              ),
            )
          : isDark
              ? TextLabelL2Light(
                  text: text,
                  textAlign: TextAlign.center,
                )
              : TextLabelL2Dark(
                  text: text,
                  textAlign: TextAlign.center,
                ),
    );
  }
}
