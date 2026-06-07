// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:uikit/uikit.dart';
import 'package:validatorless/validatorless.dart';

class UserUpdatePalyerIdForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController playerIdEC;

  const UserUpdatePalyerIdForm({
    super.key,
    required this.formKey,
    required this.playerIdEC,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: SizeToken.sm,
        children: [
          InputForm(
            hintText: "Player Id",
            controller: playerIdEC,
            textInputAction: TextInputAction.next,
            labelText: "Player Id",
            prefixIcon: IconConstant.person,
            validator: Validatorless.multiple([
              Validatorless.required(TextConstant.fieldError),
            ]),
          ),
        ],
      ),
    );
  }
}
