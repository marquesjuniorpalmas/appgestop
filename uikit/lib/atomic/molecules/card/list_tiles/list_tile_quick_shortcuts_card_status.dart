// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ListTileQuickShortcutsCardStatus extends StatelessWidget {
  final bool isSuccessful;
  final String title;
  final String subtitle;
  final String leadingIcon;
  final void Function()? onTap;
  const ListTileQuickShortcutsCardStatus({
    super.key,
    this.isSuccessful = false,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SizeToken.md),
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: SizeToken.md, vertical: SizeToken.md),
        decoration: BoxDecoration(
          color: ColorToken.light,
          borderRadius: BorderRadius.circular(SizeToken.md),
          border: Border.all(
            color: ColorToken.dark.withValues(alpha: 0.15),
            width: 0.1,
          ),
          boxShadow: [
            BoxShadow(
              color: ColorToken.dark.withValues(alpha: 0.1),
              blurRadius: 0.5,
              spreadRadius: 0,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: ListTile(
          minVerticalPadding: 0,
          contentPadding: EdgeInsets.zero,
          title: TextLabelL4Dark(text: title),
          subtitle: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextBodyB2SemiDark(
                text: subtitle,
              ),
            ],
          ),
          leading: isSuccessful
              ? IconSuperLargeSuccess(
                  icon: leadingIcon,
                  isBackgroundColor: true,
                )
              : IconSuperLargeWarning(
                  icon: leadingIcon,
                  isBackgroundColor: true,
                ),
        ),
      ),
    );
  }
}
