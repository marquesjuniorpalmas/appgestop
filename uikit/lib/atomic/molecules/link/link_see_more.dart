// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LinkSeeMore extends StatelessWidget {
  final String text;
  final String? beforeText;
  final bool dropShadow;

  final void Function() onTap;
  const LinkSeeMore({
    super.key,
    required this.text,
    this.beforeText,
    this.dropShadow = false,
    required this.onTap,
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
            ])
          : TextLabelL4Info(text: text, dropShadow: dropShadow),
    );
  }
}
