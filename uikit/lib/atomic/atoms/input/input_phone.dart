// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:uikit/tokens/token.dart';

class InputPhone extends StatefulWidget {
  final Function(PhoneNumber)? onPhoneChanged;
  final List<String>? countries;
  final PhoneNumber initialPhone;
  final TextEditingController controller;
  final double? borderRadius;
  final bool errorShadow;
  final bool hasShadowInput;
  final String? Function(String?)? validator;
  final bool isTextActive;
  final String hintText;

  const InputPhone({
    super.key,
    this.onPhoneChanged,
    this.countries,
    required this.initialPhone,
    required this.controller,
    this.borderRadius,
    this.errorShadow = false,
    this.hasShadowInput = true,
    this.validator,
    this.isTextActive = false,
    required this.hintText,
  });

  @override
  State<InputPhone> createState() => _InputPhoneState();
}

class _InputPhoneState extends State<InputPhone> {
  final ValueNotifier<bool> _hasErrorNotifier = ValueNotifier<bool>(false);
  @override
  void dispose() {
    _hasErrorNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _hasErrorNotifier,
      builder: (context, hasError, child) => Container(
        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(widget.borderRadius ?? SizeToken.md),
          boxShadow: (widget.hasShadowInput && !hasError)
              ? [
                  BoxShadow(
                    color: ColorToken.dark.withValues(alpha: 0.25),
                    offset: const Offset(0, 0),
                    blurRadius: 0.1,
                    spreadRadius: 0,
                  ),
                ]
              : [],
        ),
        child: InternationalPhoneNumberInput(
          hintText: widget.hintText,
          onInputChanged: widget.onPhoneChanged,
          countries: widget.countries,
          initialValue: widget.initialPhone,
          textStyle: Style.b1(
            color: ColorToken.dark,
          ),
          selectorButtonOnErrorPadding: 0,
          scrollPadding: EdgeInsets.zero,
          selectorConfig: const SelectorConfig(
            selectorType: PhoneInputSelectorType.DROPDOWN,
            setSelectorButtonAsPrefixIcon: true,
            leadingPadding: 0,
            useBottomSheetSafeArea: true,
            trailingSpace: false,
            showFlags: true,
            useEmoji: true,
          ),
          ignoreBlank: false,
          autoValidateMode: AutovalidateMode.onUserInteraction,
          selectorTextStyle: Style.b1(
            color: ColorToken.dark,
          ),
          textFieldController: widget.controller,
          formatInput: true,
          keyboardType: const TextInputType.numberWithOptions(
            signed: false,
            decimal: false,
          ),
          inputDecoration: InputDecoration(
            filled: true,
            fillColor: ColorToken.neutral,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: SizeToken.md,
              vertical: 0,
            ),
            isDense: true,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(
                  Radius.circular(widget.borderRadius ?? SizeToken.md)),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(
                  Radius.circular(widget.borderRadius ?? SizeToken.md)),
              borderSide: BorderSide.none,
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(
                  Radius.circular(widget.borderRadius ?? SizeToken.md)),
              borderSide: BorderSide.none,
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(
                  Radius.circular(widget.borderRadius ?? SizeToken.md)),
              borderSide: const BorderSide(color: ColorToken.danger, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(
                  Radius.circular(widget.borderRadius ?? SizeToken.md)),
              borderSide: const BorderSide(color: ColorToken.danger, width: 1),
            ),
            errorStyle: Style.b2(color: ColorToken.danger),
            hintText: widget.hintText,
            hintStyle: Style.b1(
                color: widget.isTextActive
                    ? ColorToken.dark
                    : ColorToken.semiDark),
          ),
          validator: (val) {
            if (widget.validator != null) {
              final errorText = widget.validator!(val);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _hasErrorNotifier.value = errorText != null;
              });
              return errorText;
            }
            return null;
          },
        ),
      ),
    );
  }
}
