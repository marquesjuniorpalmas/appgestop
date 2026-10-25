// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class PopupMenuItemExtraWidget extends StatelessWidget {
  final Widget menuIcon;
  final String firstLabel;
  final String firstIcon;
  final void Function() firtOnTap;

  const PopupMenuItemExtraWidget({
    super.key,
    required this.menuIcon,
    required this.firstLabel,
    required this.firstIcon,
    required this.firtOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return PopUpMenu(
      offset: const Offset(0, -50),

      menuPadding: const EdgeInsets.symmetric(
        horizontal: 0,
        vertical: SizeToken.xxs,
      ),
      maxWidth: 230,
      icon: menuIcon,
      menuList: [
        PopupMenuItem(
          onTap: firtOnTap,
          child: Row(
            children: [
              IconLargeDark(icon: firstIcon),
              TextLabelL4Dark(text: firstLabel),
            ],
          ),
        ),
      ],
    );
  }
}
