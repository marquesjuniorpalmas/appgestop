// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LinkSeeMoreIcon extends StatelessWidget {
  final String text;
  final String? beforeText;
  final bool dropShadow;
  final String icon;

  final void Function() onTap;
  const LinkSeeMoreIcon({
    super.key,
    required this.text,
    this.beforeText,
    this.dropShadow = false,
    required this.onTap,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: beforeText != null
          ? Wrap(children: [
              TextLabelL4Secondary(
                text: beforeText.toString(),
              ),
              TextLabelL4Info(text: text, dropShadow: dropShadow),
              IconMediumSemiDark(icon: icon)
            ])
          : Row(
            children: [
              TextLabelL4Info(text: text, dropShadow: dropShadow),
              IconMediumInfo(icon: icon, padding: SizeToken.xxs,)
            ],
          ),
    );
  }
}
