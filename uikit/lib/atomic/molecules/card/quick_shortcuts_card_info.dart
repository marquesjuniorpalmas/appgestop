import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class QuickShortcutsCardInfo extends StatelessWidget {
  final String label;
  final String icon;
  final void Function()? onTap;

  const QuickShortcutsCardInfo(
      {super.key, required this.label, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(SizeToken.sm),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(SizeToken.sm),
          border: Border.all(color: ColorToken.dark.withValues(alpha: 0.25), width: 0.1, )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: SizeToken.xs,
          children: [
            ClipOval(
              child: Container(
                width: 80,
                height: 80,
                color: ColorToken.semiInfo,
                alignment: Alignment.center,
                child: IconLargeInfo(icon: icon),
              ),
            ),
            SizedBox(
              width: 80,
              child: TextBodyB1Dark(text: label, isCenter: true,))
          ],
        ),
      ),
    );
  }
}
