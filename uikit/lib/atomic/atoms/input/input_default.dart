// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uikit/uikit.dart';

class InputDefault extends StatefulWidget {
  final String? prefixIcon;
  final String? prefix;
  final String? sufixIcon;
  final bool inWallpaper;
  final void Function()? onTap;
  final TextInputType? keyBoardType;
  final String hintText;
  final int maxLines;
  final bool obscureText;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final void Function()? sufixOnTap;
  final double? paddingLeftPrefix;
  final double? paddingLeftSufix;
  final bool isTextActive;
  final bool enable;
  final bool errorShadow;
  final bool hasShadowInput;
  final double? borderRadius;

  const InputDefault({
    super.key,
    this.prefixIcon,
    this.prefix,
    this.sufixIcon,
    this.inWallpaper = false,
    this.onTap,
    this.keyBoardType,
    required this.hintText,
    this.maxLines = 1,
    this.obscureText = false,
    this.focusNode,
    this.textInputAction,
    this.inputFormatters,
    this.validator,
    this.controller,
    this.onChanged,
    this.sufixOnTap,
    this.paddingLeftPrefix,
    this.paddingLeftSufix,
    this.isTextActive = false,
    this.enable = true,
    this.errorShadow = false,
    this.hasShadowInput = false,
    this.borderRadius,
  });

  @override
  State<InputDefault> createState() => _InputDefaultState();
}

class _InputDefaultState extends State<InputDefault> {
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
      builder: (context, hasError, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(widget.borderRadius ?? SizeToken.lg),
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
          child: TextFormField(
            enabled: true,
            focusNode: widget.focusNode,
            onTap: widget.onTap,
            obscureText: widget.obscureText,
            readOnly: !widget.enable || widget.onTap != null,
            keyboardType: widget.keyBoardType,
            maxLines: widget.maxLines,
            style: Style.b1(
                color: widget.enable ? ColorToken.dark : ColorToken.semiDark),
            textInputAction: widget.textInputAction,
            controller: widget.controller,
            autovalidateMode: AutovalidateMode.disabled,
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
            cursorErrorColor: ColorToken.dark,
            cursorColor: ColorToken.dark,
            inputFormatters: widget.inputFormatters,
            decoration: InputDecoration(
              filled: true,
              fillColor: ColorToken.neutral,
              contentPadding: const EdgeInsets.all(SizeToken.sm),
              isDense: true,
              prefixText: widget.prefix,
              prefixStyle: Style.b1(color: ColorToken.dark),
              prefixIconConstraints:
                  const BoxConstraints(minWidth: 0, minHeight: 0),
              suffixIconConstraints:
                  const BoxConstraints(minWidth: 0, minHeight: 0),
              suffixIcon: Padding(
                padding: EdgeInsets.only(
                    right:
                        widget.sufixIcon != null ? SizeToken.sm : SizeToken.md,
                    left: widget.sufixIcon != null ? 0 : SizeToken.xxs),
                child: widget.sufixIcon != null
                    ? widget.isTextActive
                        ? IconLargeDark(
                            onTap: widget.sufixOnTap,
                            icon: widget.sufixIcon!,
                            isNarrow: true,
                          )
                        : IconLargeSemiDark(
                            onTap: widget.sufixOnTap,
                            icon: widget.sufixIcon!,
                            padding: SizeToken.sm,
                          )
                    : const SizedBox.shrink(),
              ),
              prefixIcon: widget.isTextActive
                  ? const Padding(padding: EdgeInsets.only(right: SizeToken.sm))
                  : Padding(
                      padding: EdgeInsets.only(
                          right: widget.paddingLeftPrefix ?? 0,
                          left: widget.prefixIcon != null
                              ? SizeToken.lg
                              : SizeToken.sm,
                          bottom: 3),
                      child: widget.prefixIcon != null
                          ? IconLargeSemiDark(
                              icon: widget.prefixIcon!,
                              padding: 3,
                            )
                          : const SizedBox.shrink(),
                    ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                    Radius.circular(widget.borderRadius ?? SizeToken.lg)),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                    Radius.circular(widget.borderRadius ?? SizeToken.lg)),
                borderSide: BorderSide.none,
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                    Radius.circular(widget.borderRadius ?? SizeToken.lg)),
                borderSide: BorderSide.none,
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                    Radius.circular(widget.borderRadius ?? SizeToken.lg)),
                borderSide:
                    const BorderSide(color: ColorToken.danger, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                    Radius.circular(widget.borderRadius ?? SizeToken.lg)),
                borderSide:
                    const BorderSide(color: ColorToken.danger, width: 1),
              ),
              errorStyle: widget.errorShadow
                  ? Style.b2(
                          color: widget.inWallpaper
                              ? ColorToken.light
                              : ColorToken.danger)
                      .copyWith(
                      shadows: const [
                        Shadow(
                          offset: Offset(0, 0),
                          blurRadius: 12,
                          color: ColorToken.dark,
                        ),
                      ],
                    )
                  : Style.b2(color: ColorToken.danger),
              hintText: widget.hintText,
              hintStyle: Style.b1(color: widget.isTextActive ? ColorToken.dark: ColorToken.semiDark),
            ),
            onChanged: widget.onChanged,
          ),
        );
      },
    );
  }
}
