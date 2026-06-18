// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ButtonTextInfo extends StatelessWidget {
  final String text;
  final bool isLoading;
  final String? icon;
  final void Function()? onPressed;
  const ButtonTextInfo({
    super.key,
    required this.text,
    this.isLoading = false,
    this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonDefault(
      padding: const EdgeInsets.symmetric(
          horizontal: SizeToken.lg, vertical: SizeToken.sm),
      backgroundColor: ColorToken.semiInfo,
      onPressed: isLoading ? null : onPressed,
      child: isLoading
          ? const SizedBox(
              height: SizeToken.lg,
              width: SizeToken.lg,
              child: CircularProgressIndicator(
                color: ColorToken.info,
              ),
            )
          : icon != null
              ? Wrap(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: SizeToken.xxs, top: 3),
                      child: IconMediumInfo(
                        icon: icon!,
                        isBackgroundColor: false,
                        padding: 0,
                      ),
                    ),
                    TextLabelL2Info(text: text, hasUderline: false,),
                  ],
                )
              :  TextLabelL2Info(text: text, hasUderline: false,),
    );
  }
}
