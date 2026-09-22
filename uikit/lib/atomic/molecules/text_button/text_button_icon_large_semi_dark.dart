// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/atomic/atomic.dart';

class TextButtonIconLargeSemiDark extends StatelessWidget {
  final String text;
  final String icon;
  final bool isRightIcon;
  final String? messageTootip;
  final void Function()? onPressed;
  final int? durationTootip;
  const TextButtonIconLargeSemiDark({
    super.key,
    required this.text,
    required this.icon,
    this.isRightIcon = false,
    this.messageTootip,
    this.onPressed,
    this.durationTootip,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      iconAlignment: isRightIcon ? IconAlignment.end : IconAlignment.start,
      onPressed: onPressed,
      style: ButtonStyle(
        padding: WidgetStateProperty.all(EdgeInsets.zero),
      ),
      label: TextLabelL1Dark(text: text),
      icon: IconLargeSemiDark(
        icon: icon,
        isBackgroundColor: false,
        padding: 0,
        messageTootip: messageTootip,
        durationTootip: durationTootip,
      ),
    );
  }
}
