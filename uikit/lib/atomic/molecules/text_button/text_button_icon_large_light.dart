// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/atomic/atomic.dart';

class TextButtonIconLargeLight extends StatelessWidget {
  final String text;
  final String icon;
  final void Function()? onPressed;
  const TextButtonIconLargeLight({
    super.key,
    required this.text,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      label: TextLabelL1Light(text: text,),
      icon: IconLargeLigth(icon: icon, padding: 0,),
    );
  }
}
