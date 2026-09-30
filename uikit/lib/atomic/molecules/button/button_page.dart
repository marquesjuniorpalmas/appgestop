// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ButtonPage extends StatelessWidget {
  final int pageNumber;
  final bool isSelected;
  final void Function()? onPressed;
  const ButtonPage({
    super.key,
    required this.pageNumber,
    this.isSelected = false,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: SizeToken.xxs),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: SizeToken.sm,
            vertical: SizeToken.xs,
          ),
          decoration: BoxDecoration(
            color: isSelected ? ColorToken.dark : Colors.transparent,
            borderRadius: BorderRadius.circular(SizeToken.xxs),
            border: Border.all(
              color: isSelected ? ColorToken.dark : ColorToken.dark.withValues(alpha: 0.1),
            ),
          ),
          child: isSelected
              ? TextLabelL2Light(text: pageNumber.toString())
              : TextLabelL2SemiDark(text: pageNumber.toString()),
        ),
      ),
    );
  }
}
