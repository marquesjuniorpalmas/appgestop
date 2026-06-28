// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/atomic/atomic.dart';

class TextButtonIconInfo extends StatelessWidget {
  final String text;
  final String icon;
  final void Function()? onPressed;
  const TextButtonIconInfo({
    super.key,
    required this.text,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      label: TextLabelL4Info(text: text),
      icon: IconMediumInfo(
        icon: icon,
        isBackgroundColor: false,
        padding: 0,
      ),
    );
  }
}
