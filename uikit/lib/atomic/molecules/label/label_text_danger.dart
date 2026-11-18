// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelTextDanger extends StatelessWidget {
  final bool isDark;
  final String? icon;
  final String text;
  final double? horizontalPadding;
  const LabelTextDanger({
    super.key,
    this.isDark = false,
    this.icon,
    required this.text,
    this.horizontalPadding,
  });

  @override
  Widget build(BuildContext context) {
    return LabelDefault(
        horizontalPadding: horizontalPadding,
        borderRadius: SizeToken.xxs,
        text: isDark
            ? icon != null
                ? Row(
                  spacing: SizeToken.xxs,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconMediumLight(icon: icon!, padding: 0),
                      TextLabelL6Light(text: text)
                    ],
                  )
                : TextLabelL6Light(text: text)
            : icon != null
                ? Row(
                  spacing: SizeToken.xxs,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconMediumDanger(icon: icon!, padding: 0),
                      TextLabelL6Danger(text: text)
                    ],
                  )
                : TextLabelL6Danger(text: text),
        color: isDark ? ColorToken.danger : ColorToken.semiDanger);
  }
}
