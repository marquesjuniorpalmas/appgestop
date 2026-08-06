import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class CardNotificationWarning extends StatelessWidget {
  final String title;
  final String subtitle;
  final String leadingIcon;
  const CardNotificationWarning(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.leadingIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SizeToken.md),
      decoration: BoxDecoration(
        color: ColorToken.semiWarning,
        borderRadius: BorderRadius.circular(SizeToken.sm),
      ),
      child:Row(
        spacing: SizeToken.sm,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconLargeWarning(
            icon: leadingIcon,
            isNarrow: true,
            isBackgroundColor: true,
            padding: SizeToken.xs,
            borderRadius: SizeToken.xs,
            backgroundColor: ColorToken.warning.withValues(alpha: 0.1),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextHeadlineH2Warning(text: title),
              TextBodyB2Warning(
                text: subtitle,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
