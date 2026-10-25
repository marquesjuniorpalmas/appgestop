// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/enums/document_status_enum.dart';

class CardItemMenuStatusDocumentWidget extends StatelessWidget {
  final DocumentStatusEnum documentStatusEnum;
  final String title;
  final String subtitle;
  final String leadingIcon;
  final String? replacePendingSubtitleText;
  final Function()? onTap;
  final BorderRadius? borderRadiusOnTap;
  final Widget? trailing;
  const CardItemMenuStatusDocumentWidget({
    super.key,
    required this.documentStatusEnum,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    this.replacePendingSubtitleText,
    this.onTap,
    this.borderRadiusOnTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    switch (documentStatusEnum) {
      case DocumentStatusEnum.VALIDADO:
        return InkWell(
          borderRadius: borderRadiusOnTap,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(SizeToken.sm),
            child: CardItemMenuSuccess(
              title: title,
              subtitle: TextConstant.sendAt(subtitle),
              leadingIcon: leadingIcon,
              trailingIcon: IconConstant.arrowForwardIos,
              status: LabelIcon(
                backgroundColor: ColorToken.semiSuccess,
                icon: IconLargeSuccess(icon: IconConstant.success, padding: 0),
              ),
              trailing: trailing,
            ),
          ),
        );
      case DocumentStatusEnum.EM_ANALISE:
        return InkWell(
          borderRadius: borderRadiusOnTap,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(SizeToken.sm),
            child: CardItemMenuWarning(
              title: title,
              subtitle: TextConstant.sendAt(subtitle),
              leadingIcon: leadingIcon,
              trailingIcon: IconConstant.arrowForwardIos,
              status: LabelIcon(
                backgroundColor: ColorToken.semiWarning,
                icon: IconLargeWarning(icon: IconConstant.schedule, padding: 0),
              ),
              trailing: trailing,
            ),
          ),
        );
      case DocumentStatusEnum.EXPIRADO:
        return InkWell(
          borderRadius: borderRadiusOnTap,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(SizeToken.sm),
            child: CardItemMenuPrimary(
              title: title,
              subtitle: TextConstant.sendAt(subtitle),
              leadingIcon: leadingIcon,
              trailingIcon: IconConstant.arrowForwardIos,
              status: LabelIcon(
                backgroundColor: ColorToken.semiPrimary,
                icon: IconLargePrimary(
                  icon: IconConstant.directorySync,
                  padding: 0,
                ),
              ),
              trailing: trailing,
            ),
          ),
        );
      case DocumentStatusEnum.OUTRO:
        return InkWell(
          borderRadius: borderRadiusOnTap,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(SizeToken.sm),
            child: CardItemMenuNeutral(
              title: title,
              subtitle: subtitle,
              leadingIcon: leadingIcon,
              trailingIcon: IconConstant.arrowForwardIos,
              status: LabelIcon(
                backgroundColor: ColorToken.neutral,
                icon: IconLargeDark(
                  icon: IconConstant.model,
                  padding: 0,
                ),
              ),
              trailing: trailing,
            ),
          ),
        );
      default:
        return InkWell(
          borderRadius: borderRadiusOnTap,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(SizeToken.sm),
            child: CardItemMenuDanger(
              isPeding: true,
              title: title,
              subtitle: replacePendingSubtitleText ?? TextConstant.notYetSend,
              leadingIcon: leadingIcon,
              trailingIcon: IconConstant.arrowForwardIos,
              status: LabelIcon(
                backgroundColor: ColorToken.semiDanger,
                icon: IconLargeDanger(icon: IconConstant.error, padding: 0),
              ),
            ),
          ),
        );
    }
  }
}
