// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/domain/entites/sistem_unit_entity.dart';
import 'package:gestop/app/features/auth/presentation/controllers/system_unit/system_unit_controller.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';

class ForgotPasswordFormWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailEC;

  ForgotPasswordFormWidget({
    super.key,
    required this.formKey,
    required this.emailEC,
  });

  final Map<int, String> companyList = {2: "Business Oportunity", 8: "Marques"};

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
              final units = systemUnitController.systemUnits ?? [];
              final selectedUnit = systemUnitController.systemUnit;

              return SelectForm(
                controller: TextEditingController(
                  text: selectedUnit?.name ?? '',
                ),
                isLoading: systemUnitController.isLoading,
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