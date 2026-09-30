// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class LabelStatusExtractSituationWidget extends StatelessWidget {
  final String statusId;
  final String status;
  const LabelStatusExtractSituationWidget({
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
        return LabelTextSecundary(text: status);
      case '3':
        return LabelTextWarning(text: status);
      default:
        return LabelTextSuccess(text: status);
    }
  }
}
