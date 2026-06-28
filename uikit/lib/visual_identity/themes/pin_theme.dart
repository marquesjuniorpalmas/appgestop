import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../../uikit.dart';

class AppPinTheme {
  static final PinTheme defaultTheme = PinTheme(
    height: 50,
    width: 50,
    textStyle: Style.b1(color: ColorToken.dark),
    decoration: BoxDecoration(
      color: ColorToken.neutral,
      borderRadius: BorderRadius.circular(SizeToken.md),
      border: Border.all(color: ColorToken.semiDark.withValues(alpha: 0.3)),
    ),
  );

  static final PinTheme errorTheme = PinTheme(
    height: 50,
    width: 50,
    textStyle: Style.b1(color: ColorToken.dark),
    decoration: BoxDecoration(
      color: ColorToken.neutral,
      borderRadius: BorderRadius.circular(SizeToken.md),
      border: Border.all(color: ColorToken.danger),
    ),
  );

  static final PinTheme focuosTheme = PinTheme(
    height: 50,
    width: 50,
    textStyle: Style.b1(color: ColorToken.dark),
    decoration: BoxDecoration(
      color: ColorToken.neutral,
      borderRadius: BorderRadius.circular(SizeToken.md),
      border: Border.all(color: ColorToken.info),
    ),
  );
}