// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ButtonDefault extends StatelessWidget {
  final void Function()? onPressed;
  final Widget child;
  final Color backgroundColor;
  final EdgeInsets padding;
  final double? borderRadius;
  final bool isBorder;
  final Widget? icon;
  const ButtonDefault({
    super.key,
    this.onPressed,
    required this.child,
    required this.backgroundColor,
    required this.padding,
    this.borderRadius,
    this.isBorder = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return icon != null
        ? ElevatedButton.icon(
            onPressed: onPressed,
            style: ButtonStyle(
              shape: WidgetStatePropertyAll<OutlinedBorder>(
                RoundedRectangleBorder(
                    side: isBorder
                        ? BorderSide(
                            color: ColorToken.dark.withValues(alpha: 0.25),
                            width: 0.2)
                        : BorderSide.none,
                    borderRadius:
                        BorderRadius.circular(borderRadius ?? SizeToken.lg)),
              ),
              elevation: const WidgetStatePropertyAll<double>(0),
              padding: WidgetStatePropertyAll(padding),
              backgroundColor: WidgetStatePropertyAll(backgroundColor),
            ),
            label: child,
            icon: icon)
        : ElevatedButton(
            onPressed: onPressed,
            style: ButtonStyle(
              shape: WidgetStatePropertyAll<OutlinedBorder>(
                RoundedRectangleBorder(
                    side: isBorder
                        ? BorderSide(
                            color: ColorToken.dark.withValues(alpha: 0.25),
                            width: 0.2)
                        : BorderSide.none,
                    borderRadius:
                        BorderRadius.circular(borderRadius ?? SizeToken.lg)),
              ),
              elevation: const WidgetStatePropertyAll<double>(0),
              padding: WidgetStatePropertyAll(padding),
              backgroundColor: WidgetStatePropertyAll(backgroundColor),
            ),
            child: child,
          );
  }
}
