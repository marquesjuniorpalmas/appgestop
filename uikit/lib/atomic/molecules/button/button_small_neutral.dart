// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ButtonSmallNeutral extends StatelessWidget {
  final String text;
  final bool isLoading;
  final bool isActive;
  final void Function()? onPressed;
  const ButtonSmallNeutral({
    super.key,
    required this.text,
    this.isLoading = false,
    this.isActive = true,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonDefault(
      borderRadius: SizeToken.md,
      isBorder: true,
      padding: const EdgeInsets.symmetric(
          horizontal: SizeToken.lg, vertical: SizeToken.sm),
      backgroundColor: isActive ? ColorToken.semiInfo : ColorToken.semiDark,
      onPressed: (isLoading || !isActive) ? null : onPressed,
      child: isLoading
          ? const SizedBox(
              height: SizeToken.lg,
              width: SizeToken.lg,
              child: CircularProgressIndicator(
                color: ColorToken.dark,
              ),
            )
          : TextLabelL2Info(text: text, hasUderline: false,),
    );
  }
}
