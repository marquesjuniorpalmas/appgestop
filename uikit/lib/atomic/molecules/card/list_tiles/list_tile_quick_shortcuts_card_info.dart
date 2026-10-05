// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ListTileQuickShortcutsCardInfo extends StatelessWidget {
  final String title;
  final String subtitle;
  final String leadingIcon;
  final String trailingIcon;
  final bool isSuccess;
  final void Function()? onTap;
  const ListTileQuickShortcutsCardInfo({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    required this.trailingIcon,
    this.onTap,
    this.isSuccess = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SizeToken.md),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: SizeToken.sm),
        decoration: BoxDecoration(
          color: ColorToken.semiInfo,
          borderRadius: BorderRadius.circular(SizeToken.md),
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
                overflow: true,
              ),
            ],
          ),
          leading: isSuccess
              ? IconSuperLargeSuccess(
                  icon: leadingIcon,
                  padding: 0,
                )
              : IconSuperLargeInfo(
                  icon: leadingIcon,
                  padding: 0,
                ),
          trailing: isSuccess
              ? IconLargeSuccess(
                  icon: trailingIcon,
                )
              : IconLargeInfo(
                  icon: trailingIcon,
                  padding: 0,
                ),
        ),
      ),
    );
  }
}
