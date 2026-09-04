import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class QuickShortcutsCardPrimary extends StatelessWidget {
  final String label;
  final String icon;
  final void Function()? onTap;

  const QuickShortcutsCardPrimary({
    super.key,
    required this.label,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SizeToken.sm),
      child: Container(
        height: double.infinity,
        padding: const EdgeInsets.all(SizeToken.xs),
        decoration: BoxDecoration(
          color: ColorToken.light, 
          borderRadius: BorderRadius.circular(SizeToken.sm),
          border: Border.all(
            color: ColorToken.dark.withValues(alpha: 0.15),
            width: 0.1,
          ),
          
          boxShadow: [
            BoxShadow(
              color: ColorToken.dark.withValues(alpha: 0.1), 
              blurRadius:0.5,
              spreadRadius: 0,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: Container(
                width: 60,
                height: 60,
                color: ColorToken.semiPrimary,
                alignment: Alignment.center,
                child: IconSuperLargePrimary(icon: icon),
              ),
            ),
            const SizedBox(height: SizeToken.xs),
            Flexible(
              child: TextLabelL6Dark(
                text: label,
                isCenter: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}