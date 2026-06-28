// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

class VerifyOptFormWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController codeEC;
  const VerifyOptFormWidget({
    super.key,
    required this.formKey,
    required this.codeEC,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: PinputDefault(
        length: 6,
        controller: codeEC,
        validator: Validatorless.multiple([
          Validatorless.required(TextConstant.fieldError),
          Validatorless.min(
            6,
            TextConstant.passwordOrCodeFiledMinCaractersError,
          ),
        ]),
      ),
    );
  }
}
