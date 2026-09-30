// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ButtonCancel extends StatelessWidget {
  final String text;
  final String? icon;
  final void Function()? onPressed;
  const ButtonCancel({
    super.key,
    required this.text,
    this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonDefault(
      padding: const EdgeInsets.symmetric(vertical: SizeToken.md),
      backgroundColor: ColorToken.neutral,
      onPressed: onPressed,
      icon: icon != null
          ? IconMediumDark(
              icon: icon!,
              isBackgroundColor: false,
              padding: 0,
            )
          : null,
      child: TextLabelL2Dark(text: text),
    );
  }
}
