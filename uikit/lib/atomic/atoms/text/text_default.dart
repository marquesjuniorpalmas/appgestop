// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class TextDefault extends StatelessWidget {
  final String text;
  final bool overflow;
  final TextStyle textStyle;
  final int? maxLines;
  final TextAlign? textAlign;
  final bool dropShadow;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final double? decorationThickness;

  const TextDefault({
    super.key,
    required this.text,
    this.overflow = false,
    required this.textStyle,
    this.maxLines,
    this.textAlign,
    this.dropShadow = false,
    this.decoration,
    this.decorationColor,
    this.decorationThickness,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      softWrap: true,
      overflow: overflow ? TextOverflow.ellipsis : null,
      style: (dropShadow
              ? textStyle.copyWith(
                  shadows: const [
                    Shadow(
                      offset: Offset(0, 0),
                      blurRadius: 50,
                      color: ColorToken.dark,
                    ),
                  ],
                )
              : textStyle)
          .copyWith(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationThickness: decorationThickness,
      ),
      maxLines: maxLines,
      textAlign: textAlign,
    );
  }
}
