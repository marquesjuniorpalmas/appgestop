// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class MenuItem extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  final double? paddinIcon;
  final String icon;
  final bool isDanger;
  final bool isSuccess;
  const MenuItem({
    super.key,
    required this.text,
    this.onPressed,
    this.paddinIcon,
    required this.icon,
    this.isDanger = false,
    this.isSuccess = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: SizeToken.md,
        left: SizeToken.lg,
        right: SizeToken.lg,
      ),
      child: InkWell(
        onTap: onPressed,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: paddinIcon != null
                  ? EdgeInsets.symmetric(horizontal: paddinIcon!)
                  : EdgeInsets.zero,
              child: isDanger
                  ? IconLargeDanger(
                      icon: icon,
                    )
                  : isSuccess
                      ? IconLargeSuccess(icon: icon)
                      : IconLargeDark(
                          icon: icon,
                        ),
            ),
            isDanger
                ? TextLabelL2Danger(text: text)
                : TextLabelL2Dark(text: text)
          ],
        ),
      ),
    );
  }
}
