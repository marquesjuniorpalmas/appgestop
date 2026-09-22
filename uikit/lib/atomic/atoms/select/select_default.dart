import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uikit/uikit.dart';

class SelectDefault extends StatelessWidget {
  final dynamic value;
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
  final FormFieldValidator<dynamic>? validator;
  final TextEditingController? controller;
  final void Function(dynamic value) onChanged;
  final void Function()? sufixOnTap;
  final double? paddingLeftPrefix;
  final double? paddingLeftSufix;
  final bool isTextActive;
  final bool enable;
  final bool errorShadow;
  final bool hasShadowInput;
  final double? borderRadius;
  final bool allSent;
  final List<DropdownMenuItem<dynamic>>? items;
  final bool isLoading; 

  const SelectDefault({
    super.key,
    this.value,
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
    required this.onChanged,
    this.sufixOnTap,
    this.paddingLeftPrefix,
    this.paddingLeftSufix,
    this.isTextActive = false,
    this.enable = true,
    this.errorShadow = false,
    this.hasShadowInput = false,
    this.borderRadius,
    this.allSent = false,
    this.items,
    this.isLoading = false, 
  });

  @override
  Widget build(BuildContext context) {
    return FormField<dynamic>(
      initialValue: value,
      validator: validator,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.centerRight,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      borderRadius ?? SizeToken.lg,
                    ),
                    boxShadow: hasShadowInput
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
                  child: DropdownButtonFormField<dynamic>(
                    initialValue: field.value,
                    validator: (_) => null,
                    style: Style.b1(color: ColorToken.dark),
                    isExpanded: true,
                    items: items,
                    selectedItemBuilder: (context) {
                      return items?.map((item) {
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                item.value.toString(),
                                softWrap: true,
                                maxLines: 3,
                                overflow: TextOverflow.visible,
                                style: Style.b1(color: ColorToken.dark),
                              ),
                            );
                          }).toList() ??
                          [];
                    },
                    onChanged: (enable && !isLoading)
                        ? (value) {
                            field.didChange(value);
                            onChanged(value);
                          }
                        : null,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: ColorToken.neutral,
                      contentPadding: const EdgeInsets.all(SizeToken.sm),
                      isDense: true,
                      prefixText: prefix,
                      prefixStyle: Style.b1(color: ColorToken.dark),
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 0,
                        minHeight: 0,
                      ),
                      suffixIconConstraints: const BoxConstraints(
                        minWidth: 0,
                        minHeight: 0,
                      ),
                      suffixIcon: isLoading
                          ? const SizedBox(width: SizeToken.xl)
                          : Padding(
                              padding: EdgeInsets.only(
                                right: sufixIcon != null
                                    ? SizeToken.sm
                                    : SizeToken.md,
                                left: sufixIcon != null ? 0 : SizeToken.xxs,
                              ),
                              child: sufixIcon != null
                                  ? isTextActive
                                      ? IconLargeDark(
                                          onTap: sufixOnTap,
                                          icon: sufixIcon!,
                                          isNarrow: true,
                                        )
                                      : IconLargeSemiDark(
                                          onTap: sufixOnTap,
                                          icon: sufixIcon!,
                                          padding: SizeToken.sm,
                                        )
                                  : const SizedBox.shrink(),
                            ),
                      prefixIcon: isTextActive
                          ? const Padding(
                              padding: EdgeInsets.only(
                                right: SizeToken.sm,
                              ),
                            )
                          : Padding(
                              padding: EdgeInsets.only(
                                right: paddingLeftPrefix ?? 0,
                                left: prefixIcon != null
                                    ? SizeToken.lg
                                    : SizeToken.sm,
                              ),
                              child: (prefixIcon != null && allSent == false)
                                  ? IconLargeSemiDark(
                                      icon: prefixIcon!,
                                      padding: 3,
                                    )
                                  : (prefixIcon != null && allSent == true)
                                      ? IconLargeSuccess(
                                          icon: prefixIcon!,
                                          padding: 3,
                                        )
                                      : const SizedBox.shrink(),
                            ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          borderRadius ?? SizeToken.lg,
                        ),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          borderRadius ?? SizeToken.lg,
                        ),
                        borderSide: BorderSide.none,
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          borderRadius ?? SizeToken.lg,
                        ),
                        borderSide: BorderSide.none,
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          borderRadius ?? SizeToken.lg,
                        ),
                        borderSide: const BorderSide(
                          color: ColorToken.danger,
                          width: 1,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          borderRadius ?? SizeToken.lg,
                        ),
                        borderSide: const BorderSide(
                          color: ColorToken.danger,
                          width: 1,
                        ),
                      ),
                      errorStyle: const TextStyle(
                        height: 0,
                        fontSize: 0,
                      ),
                      hintText: hintText,
                      hintStyle: Style.b1(
                        color: isTextActive
                            ? ColorToken.dark
                            : ColorToken.semiDark,
                      ),
                    ),
                  ),
                ),
                if (isLoading)
                  const Positioned(
                    right: SizeToken.sm,
                    child: SizedBox(
                      width: SizeToken.md,
                      height: SizeToken.md,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: ColorToken.dark,
                      ),
                    ),
                  ),
              ],
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(
                  top: SizeToken.xxs,
                  left: SizeToken.xs,
                ),
                child: Text(
                  field.errorText!,
                  style: errorShadow
                      ? Style.b2(
                          color: inWallpaper
                              ? ColorToken.light
                              : ColorToken.danger,
                        ).copyWith(
                          shadows: const [
                            Shadow(
                              offset: Offset(0, 0),
                              blurRadius: 12,
                              color: ColorToken.dark,
                            ),
                          ],
                        )
                      : Style.b2(
                          color: ColorToken.danger,
                        ),
                ),
              ),
          ],
        );
      },
    );
  }
}