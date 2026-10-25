// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class CardItemMenuInfo extends StatelessWidget {
  final String title;
  final String subtitle;
  final String leadingIcon;
  final String trailingIcon;
  final bool isTrailing;
  final Widget? status;
  final Widget? trailing;
  const CardItemMenuInfo({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    required this.trailingIcon,
    this.isTrailing = true,
    this.status,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SizeToken.sm,
            children: [
              LabelIcon(
                backgroundColor: ColorToken.semiInfo,
                icon: IconLargeInfo(icon: leadingIcon, padding: 0),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextLabelL4Dark(
                      text: title,
                    ),
                    TextBodyB2SemiDark(
                      text: subtitle,
                    ),
                  ],
                ),
              ),
              if (isTrailing)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    status ?? const SizedBox.shrink(),
                    trailing??
                    IconMediumSemiDark(
                      icon: trailingIcon,
                      padding: SizeToken.sm,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}
