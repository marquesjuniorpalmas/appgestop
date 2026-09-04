import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class CardNotificationDanger extends StatelessWidget {
  final String title;
  final String subtitle;
  final String leadingIcon;
  const CardNotificationDanger(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.leadingIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SizeToken.md),
      decoration: BoxDecoration(
        color: ColorToken.semiDanger,
        borderRadius: BorderRadius.circular(SizeToken.sm),
      ),
      child: Row(
        spacing: SizeToken.sm,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          LabelIcon(
            backgroundColor: ColorToken.danger.withValues(alpha: 0.1),
            icon: IconLargeDanger(icon: leadingIcon, padding: 0),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextHeadlineH2Danger(text: title),
              TextBodyB2Danger(
                text: subtitle,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
