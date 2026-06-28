// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

class ForgotPasswordFormWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailEC;

  const ForgotPasswordFormWidget({
    super.key,
    required this.formKey,
    required this.emailEC,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: InputForm(
        hintText: TextConstant.email,
        controller: emailEC,
        textInputAction: TextInputAction.next,
        prefixIcon: IconConstant.person,
        validator: Validatorless.multiple([
          Validatorless.email(TextConstant.emailFieldError),
          Validatorless.required(TextConstant.fieldError),
        ]),
      ),
    );
  }
}
