// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/atomic/atomic.dart';

class TextButtonIconLargeInfo extends StatelessWidget {
  final String text;
  final String icon;
  final void Function()? onPressed;
  const TextButtonIconLargeInfo({
    super.key,
    required this.text,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      style: ButtonStyle(padding: WidgetStateProperty.all(EdgeInsets.zero)),
      label: TextLabelL1Dark(text: text),
      icon: IconLargeInfo(
        icon: icon,
        isBackgroundColor: false,
        padding: 0,
      ),
    );
  }
}
