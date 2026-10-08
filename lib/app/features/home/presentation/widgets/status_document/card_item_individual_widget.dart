// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';

class CardItemIndividualWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String leadingIcon;
  final Function()? onTap;
  final BorderRadius? borderRadiusOnTap;
  final bool isTrailing;
  const CardItemIndividualWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    this.onTap,
    this.borderRadiusOnTap,
    this.isTrailing = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: borderRadiusOnTap,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(SizeToken.sm),
        child: CardItemMenuInfo(
          title: title,
          subtitle: subtitle,
          leadingIcon: leadingIcon,
          isTrailing: isTrailing,
          trailingIcon: IconConstant.arrowForwardIos,
        ),
      ),
    );
  }
}
