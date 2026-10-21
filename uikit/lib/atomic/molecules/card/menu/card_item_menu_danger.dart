// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class CardItemMenuDanger extends StatelessWidget {
  final String title;
  final String subtitle;
  final String leadingIcon;
  final String trailingIcon;
  final Widget status;
  final bool isPeding;
  final Widget? trailing;

  const CardItemMenuDanger({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    required this.trailingIcon,
    required this.status,
    this.isPeding = false,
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
                backgroundColor: ColorToken.semiDanger,
                icon: IconLargeDanger(icon: leadingIcon, padding: 0),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextLabelL4Dark(
                      text: title,
                    ),
                    isPeding
                        ? TextBodyB2Danger(text: subtitle)
                        : TextBodyB2SemiDark(
                            text: subtitle,
                          ),
                  ],
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  status,
                  trailing ??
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
