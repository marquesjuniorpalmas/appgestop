// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/visibility_field/visibility_field_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

class UserLoginFormWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailEC;
  final TextEditingController passwordEC;

  UserLoginFormWidget({
    super.key,
    required this.formKey,
    required this.emailEC,
    required this.passwordEC,
  });

  final visiblityFieldController = VisibilityFieldController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: SizeToken.sm,
        children: [
          InputForm(
            hintText: TextConstant.email,
            controller: emailEC,
            textInputAction: TextInputAction.next,
            labelText: TextConstant.email,
            prefixIcon: IconConstant.person,
            validator: Validatorless.multiple([
              Validatorless.email(TextConstant.emailFieldError),
              Validatorless.required(TextConstant.fieldError),
            ]),
          ),
          Observer(
            builder: (_) {
              return InputForm(
                hintText: TextConstant.password,
                controller: passwordEC,
                prefixIcon: IconConstant.lock,
                textInputAction: TextInputAction.done,
                labelText: TextConstant.password,
                obscureText: visiblityFieldController.isVisible,
                sufixOnTap: visiblityFieldController.toggleVisibility,
                sufixIcon: visiblityFieldController.isVisible
                    ? IconConstant.visibilityOff
                    : IconConstant.visibility,
                validator: Validatorless.multiple([
                  Validatorless.required(TextConstant.fieldError),
                ]),
              );
            },
          ),
        ],
      ),
    );
  }
}
