// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ButtonSmallDark extends StatelessWidget {
  final String text;
  final bool isLoading;
  final bool isActive;
  final String? icon;
  final void Function()? onPressed;
  const ButtonSmallDark({
    super.key,
    required this.text,
    this.isLoading = false,
    this.isActive = true,
    this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonDefault(
      icon: icon != null
          ? IconLargeLigth(
              icon: icon!,
              isBackgroundColor: false,
              padding: 0,
            )
          : null,
      borderRadius: SizeToken.md,
      padding: const EdgeInsets.symmetric(
          horizontal: SizeToken.lg, vertical: SizeToken.sm),
      backgroundColor: isActive ? ColorToken.dark : ColorToken.semiDark,
      onPressed: (isLoading || !isActive) ? null : onPressed,
      child: isLoading
          ? const SizedBox(
              height: SizeToken.lg,
              width: SizeToken.lg,
              child: CircularProgressIndicator(
                color: ColorToken.light,
              ),
            )
          : TextLabelL2Light(text: text),
    );
  }
}
