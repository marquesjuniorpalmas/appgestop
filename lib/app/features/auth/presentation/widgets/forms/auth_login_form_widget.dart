// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/controllers/visibility_field/visibility_field_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/domain/entites/sistem_unit_entity.dart';
import 'package:gestop/app/features/auth/presentation/controllers/system_unit/system_unit_controller.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

class AuthLoginFormWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailEC;
  final TextEditingController passwordEC;

  AuthLoginFormWidget({
    super.key,
    required this.formKey,
    required this.emailEC,
    required this.passwordEC,
  });

  final visiblityFieldController = VisibilityFieldController();

  final systemUnitController = Injector.get<SystemUnitController>();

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
            prefixIcon: IconConstant.mail,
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
          Observer(
            builder: (_) {
              final units = systemUnitController.systemUnits ?? [];
              final selectedUnit = systemUnitController.systemUnit;

              return SelectForm(
                isLoading: systemUnitController.isLoading,
                controller: TextEditingController(
                  text: selectedUnit?.name ?? '',
                ),
                value: selectedUnit,
                prefixIcon: IconConstant.arrowDropDownCircle,
                errorShadow: false,
                hintText: TextConstant.select,
                textInputAction: TextInputAction.done,
                validator: (value) {
                  if (value == null) {
                    return TextConstant.fieldError;
                  }
                  return null;
                },
                onChanged: (value) async {
                  if (value is SystemUnitEntity) {
                    await systemUnitController.setSystemUnit(value);
                  }
                },
                items: units
                    .map(
                      (unit) => DropdownMenuItem<SystemUnitEntity>(
                        value: unit,
                        child: Text(unit.name),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
