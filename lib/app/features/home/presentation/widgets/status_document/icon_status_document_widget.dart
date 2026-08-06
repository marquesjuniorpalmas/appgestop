// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';

import 'package:gestop/app/features/home/domain/enums/document_status_enum.dart';
import 'package:uikit/uikit.dart';

class IconStatusDocumentWidget extends StatelessWidget {
  final DocumentStatusEnum documentStatusEnum;
  const IconStatusDocumentWidget({super.key, required this.documentStatusEnum});

  @override
  Widget build(BuildContext context) {
    switch (documentStatusEnum) {
      case DocumentStatusEnum.PENDENTE:
        return Container(
          margin: EdgeInsets.zero,
          padding: EdgeInsets.all(SizeToken.xs),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SizeToken.xs),
            color: ColorToken.semiDanger,
          ),
          child: IconLargeDanger(icon: IconConstant.error, padding: 0),
        );
      case DocumentStatusEnum.EM_ANALISE:
        return Container(
          margin: EdgeInsets.zero,
          padding: EdgeInsets.all(SizeToken.xs),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SizeToken.xs),
            color: ColorToken.semiWarning,
          ),
          child: IconLargeWarning(icon: IconConstant.schedule, padding: 0),
        );
      case DocumentStatusEnum.EXPIRADO:
        return Container(
          margin: EdgeInsets.zero,
          padding: EdgeInsets.all(SizeToken.xs),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SizeToken.xs),
            color: ColorToken.semiPrimary,
          ),
          child: IconLargePrimary(icon: IconConstant.timerOff, padding: 0),
        );
      default:
        return Container(
          margin: EdgeInsets.zero,
          padding: EdgeInsets.all(SizeToken.xs),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SizeToken.xs),
            color: ColorToken.semiSuccess,
          ),
          child: IconLargeSuccess(icon: IconConstant.success, padding: 0),
        );
    }
  }
}
