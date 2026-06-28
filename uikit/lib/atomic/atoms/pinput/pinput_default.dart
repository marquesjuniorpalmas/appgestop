// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:uikit/visual_identity/themes/pin_theme.dart';

class PinputDefault extends StatelessWidget {
  final int length; 
  final String? Function(String?)? validator;
  final TextInputType? keyBoardType;
  final TextEditingController? controller;

  const PinputDefault({
    super.key,
    required this.length,
    this.validator,
    this.keyBoardType,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Pinput(
      length: length,
      validator: validator,
      controller: controller,
      defaultPinTheme: AppPinTheme.defaultTheme,
      errorPinTheme: AppPinTheme.errorTheme,
      focusedPinTheme: AppPinTheme.focuosTheme,
      disabledPinTheme: AppPinTheme.defaultTheme,
    );
  }
}
