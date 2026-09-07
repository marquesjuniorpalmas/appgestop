// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:uikit/uikit.dart';

class IconStatusDocumentWidget extends StatelessWidget {
  final String statusId;
  const IconStatusDocumentWidget({super.key, required this.statusId});

  @override
  Widget build(BuildContext context) {
    switch (statusId) {
      case '1':
        return IconButtonLargePrimary(
          onTap: () {},
          icon: IconConstant.grading,
          backgroundColor: ColorToken.semiPrimary,
        );
      case '2':
        return IconButtonLargeWarning(
          onTap: () {},
          icon: IconConstant.grading,
          backgroundColor: ColorToken.semiWarning,
        );
      case '3':
        return IconButtonLargeLight(
          onTap: () {},
          icon: IconConstant.grading,
          backgroundColor: ColorToken.dark,
        );
      case '4':
        return IconButtonLargeDark(
          onTap: () {},
          icon: IconConstant.grading,
          backgroundColor: ColorToken.neutral,
        );
      case '5':
        return IconButtonLargeSecundary(
          onTap: () {},
          icon: IconConstant.grading,
          backgroundColor: ColorToken.semiSecundary,
        );
      case '6':
        return IconButtonLargeSuccess(
          onTap: () {},
          icon: IconConstant.grading,
          backgroundColor: ColorToken.semiSuccess,
        );
      default:
        return IconButtonLargeInfo(
          onTap: () {},
          icon: IconConstant.grading,
          backgroundColor: ColorToken.semiInfo,
        );
    }
  }
}
