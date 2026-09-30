// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';

class LeadingStatusContractSituationWidget extends StatelessWidget {
  final String statusId;
  final void Function() onTap;
  const LeadingStatusContractSituationWidget({
    super.key,
    required this.statusId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    switch (statusId) {
      case '1':
        return IconButtonLargePrimary(
          backgroundColor: ColorToken.semiPrimary,
          onTap: onTap,
          icon: IconConstant.handshake,
        );
      case '2':
        return IconButtonLargeWarning(
          backgroundColor: ColorToken.semiWarning,
          onTap: onTap,
          icon: IconConstant.handshake,
        );
      case '3':
        return IconButtonLargeSuccess(
          backgroundColor: ColorToken.semiSuccess,
          onTap: onTap,
          icon: IconConstant.handshake,
        );
      case '4':
        return IconButtonLargeDark(
          backgroundColor: ColorToken.neutral,
          onTap: onTap,
          icon: IconConstant.handshake,
        );
      default:
        return IconButtonLargeLight(
          backgroundColor: ColorToken.dark,
          onTap: onTap,
          icon: IconConstant.handshake,
        );
    }
  }
}
