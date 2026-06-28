// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/visibility_field/visibility_field_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

class ResetPasswordFormWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController passwordEC;
  final TextEditingController passwordConformationEC;

  ResetPasswordFormWidget({
    super.key,
    required this.formKey,
    required this.passwordEC,
    required this.passwordConformationEC,
  });

  final visiblityFieldControllerPassword = VisibilityFieldController();
  final visiblityFieldControllerPasswordConfirmation =
      VisibilityFieldController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: SizeToken.sm,
        children: [
          Observer(
            builder: (_) {
              return InputForm(
                hintText: TextConstant.password,
                controller: passwordEC,
                prefixIcon: IconConstant.lock,
                textInputAction: TextInputAction.done,
                obscureText: visiblityFieldControllerPassword.isVisible,
                sufixOnTap: visiblityFieldControllerPassword.toggleVisibility,
                sufixIcon: visiblityFieldControllerPassword.isVisible
                    ? IconConstant.visibilityOff
                    : IconConstant.visibility,
                validator: Validatorless.multiple([
                  Validatorless.required(TextConstant.fieldError),
                  Validatorless.min(
                    6,
                    TextConstant.passwordOrCodeFiledMinCaractersError,
                  ),
                ]),
              );
            },
          ),
          Observer(
            builder: (_) {
              return InputForm(
                hintText: TextConstant.passwordConfirmation,
                controller: passwordConformationEC,
                prefixIcon: IconConstant.lock,
                textInputAction: TextInputAction.done,
                obscureText:
                    visiblityFieldControllerPasswordConfirmation.isVisible,
                sufixOnTap: visiblityFieldControllerPasswordConfirmation
                    .toggleVisibility,
                sufixIcon:
                    visiblityFieldControllerPasswordConfirmation.isVisible
                    ? IconConstant.visibilityOff
                    : IconConstant.visibility,
                validator: Validatorless.multiple([
                  Validatorless.required(TextConstant.fieldError),
                  Validatorless.min(
                    6,
                    TextConstant.passwordOrCodeFiledMinCaractersError,
                  ),
                  Validatorless.compare(
                    passwordEC,
                    TextConstant.passwordFiledNotEqualsError,
                  ),
                ]),
              );
            },
          ),
        ],
      ),
    );
  }
}
