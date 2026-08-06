import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class CardNotificationPrimary extends StatelessWidget {
  final String title;
  final String subtitle;
  final String leadingIcon;
  const CardNotificationPrimary(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.leadingIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SizeToken.md),
      decoration: BoxDecoration(
        color: ColorToken.semiPrimary,
        borderRadius: BorderRadius.circular(SizeToken.sm),
      ),
      child: Row(
        spacing: SizeToken.sm,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconLargePrimary(
            icon: leadingIcon,
            isNarrow: true,
            isBackgroundColor: true,
            padding: SizeToken.xs,
            borderRadius: SizeToken.xs,
            backgroundColor: ColorToken.primary.withValues(alpha: 0.1),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextHeadlineH2Primary(text: title),
              TextBodyB2Primary(
                text: subtitle,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
