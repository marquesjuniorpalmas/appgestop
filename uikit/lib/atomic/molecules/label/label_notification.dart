import 'package:flutter/material.dart';
import 'package:uikit/atomic/atomic.dart';
import 'package:uikit/tokens/token.dart';

class LabelNotification extends StatelessWidget {
  final String number;
  const LabelNotification({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    return LabelDefault(
        text: TextLabelL5Light(text: number),
        color: ColorToken.info);
  }
}
