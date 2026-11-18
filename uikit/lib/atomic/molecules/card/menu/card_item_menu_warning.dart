// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class CardItemMenuWarning extends StatelessWidget {
  final String title;
  final String subtitle;
  final String leadingIcon;
  final String? trailingIcon;
  final Widget? status;
  final Widget? trailing;
  final bool isImage;
  final Widget? leadingWidget;
  final Widget? image;
  final Widget? subtitleWidget;

  const CardItemMenuWarning({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    this.trailingIcon,
    this.status,
    this.trailing,
    this.isImage = false,
    this.leadingWidget,
    this.image,
    this.subtitleWidget,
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
              image ??
                  LabelIcon(
                    backgroundColor: ColorToken.semiPrimary,
                    icon: IconLargePrimary(icon: leadingIcon, padding: 0),
                  ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextLabelL4Dark(
                      text: title,
                    ),
                    subtitleWidget ??
                        TextBodyB2SemiDark(
                          text: subtitle,
                        ),
                  ],
                ),
              ),
              if (trailing != null)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [status?? const SizedBox.shrink(), trailing!],
                ),
              if (trailingIcon != null)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    status?? const SizedBox.shrink(),
                    IconMediumSemiDark(
                      icon: trailingIcon!,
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
