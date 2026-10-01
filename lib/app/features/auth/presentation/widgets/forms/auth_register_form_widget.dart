// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/features/auth/domain/entites/sistem_unit_entity.dart';
import 'package:gestop/app/features/auth/presentation/controllers/system_unit/system_unit_controller.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

import 'package:gestop/app/core/controllers/visibility_field/visibility_field_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/presentation/controllers/cod_country/cod_country_phone_controller.dart';

class AuthRegisterFormWidget extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameEC;
  final TextEditingController surnameEC;
  final TextEditingController emailEC;
  final TextEditingController phoneEC;
  final TextEditingController passwordEC;
  final TextEditingController passwordConformationEC;
  final ValueChanged<String> onPhoneChanged;

  const AuthRegisterFormWidget({
    super.key,
    required this.formKey,
    required this.nameEC,
    required this.surnameEC,
    required this.emailEC,
    required this.phoneEC,
    required this.passwordEC,
    required this.passwordConformationEC,
    required this.onPhoneChanged,
  });

  @override
  State<AuthRegisterFormWidget> createState() => _AuthRegisterFormWidgetState();
}

class _AuthRegisterFormWidgetState extends State<AuthRegisterFormWidget> {
  final visiblityFieldControllerPassword = VisibilityFieldController();

  final visiblityFieldControllerPasswordConfirmation =
      VisibilityFieldController();

  final codCountryPhoneController = CodCountryPhoneController();
  final systemUnitController = Injector.get<SystemUnitController>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        spacing: SizeToken.sm,
        children: [
          InputForm(
            hintText: TextConstant.name,
            controller: widget.nameEC,
            textInputAction: TextInputAction.next,
            prefixIcon: IconConstant.person,
            validator: Validatorless.multiple([
              Validatorless.required(TextConstant.fieldError),
            ]),
          ),
          InputForm(
            hintText: TextConstant.surname,
            controller: widget.surnameEC,
            textInputAction: TextInputAction.next,
            prefixIcon: IconConstant.person,
            validator: Validatorless.multiple([
              Validatorless.required(TextConstant.fieldError),
            ]),
          ),
          InputForm(
            hintText: TextConstant.email,
            controller: widget.emailEC,
            textInputAction: TextInputAction.next,
            prefixIcon: IconConstant.mail,
            validator: Validatorless.multiple([
              Validatorless.email(TextConstant.emailFieldError),
              Validatorless.required(TextConstant.fieldError),
            ]),
          ),
          Observer(
            builder: (_) {
              return InputPhone(
                initialPhone: PhoneNumber(
                  isoCode: codCountryPhoneController.selectedCountryCode,
                ),
                onPhoneChanged: (value) {
                  codCountryPhoneController.setSelectedCountryCode(
                    value.isoCode ?? 'PT',
                  );

                  widget.onPhoneChanged(value.phoneNumber ?? '');
                },
                countries: ['PT', 'BR'],
                controller: widget.phoneEC,
                hintText: TextConstant.phoneOnly,
                validator: Validatorless.multiple([
                  Validatorless.required(TextConstant.fieldError),
                ]),
              );
            },
          ),
          Observer(
            builder: (_) {
              return InputForm(
                hintText: TextConstant.password,
                controller: widget.passwordEC,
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
                controller: widget.passwordConformationEC,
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
                    widget.passwordEC,
                    TextConstant.passwordFiledNotEqualsError,
                  ),
                ]),
              );
            },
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
