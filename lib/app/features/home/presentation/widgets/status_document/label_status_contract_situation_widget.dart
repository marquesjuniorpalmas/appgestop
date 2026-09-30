// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelStatusContractSituationWidget extends StatelessWidget {
  final String statusId;
  final String status;
  const LabelStatusContractSituationWidget({
    super.key,
    required this.statusId,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    switch (statusId) {
      case '1':
        return LabelTextPrimary(text: status);
      case '2':
        return LabelTextWarning(text: status);
      case '3':
        return LabelTextSuccess(text: status);
      case '4':
        return LabelTextNeutral(text: status);
      default:
        return LabelTextDark(text: status);
    }
  }
}
