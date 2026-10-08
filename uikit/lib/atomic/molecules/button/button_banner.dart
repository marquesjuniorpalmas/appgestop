// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:uikit/uikit.dart';
import 'package:flutter/material.dart';

class ButtonBanner extends StatelessWidget {
  final String icon;
  final String text;
  final void Function()? onPressed;
  const ButtonBanner({
    super.key,
    required this.text,
    this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonDefault(
      padding: const EdgeInsets.symmetric(vertical: SizeToken.lg),
      backgroundColor: ColorToken.info,
      onPressed: onPressed,
      child: Column(
        spacing: SizeToken.md,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButtonLargeLight(
            icon: icon,
            onTap: onPressed ?? () {},
            isBackgroundColor: true,
            backgroundColor: ColorToken.neutral.withValues(alpha: 0.3),
          ),
          TextLabelL2Light(text: text, textAlign: TextAlign.center,),
        ],
      ),
    );
  }
}
