// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cod_country_phone_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CodCountryPhoneController on CodCountryPhoneControllerBase, Store {
  late final _$selectedCountryCodeAtom = Atom(
    name: 'CodCountryPhoneControllerBase.selectedCountryCode',
    context: context,
  );

  @override
  String get selectedCountryCode {
    _$selectedCountryCodeAtom.reportRead();
    return super.selectedCountryCode;
  }

  @override
  set selectedCountryCode(String value) {
    _$selectedCountryCodeAtom.reportWrite(value, super.selectedCountryCode, () {
      super.selectedCountryCode = value;
    });
  }

  late final _$CodCountryPhoneControllerBaseActionController = ActionController(
    name: 'CodCountryPhoneControllerBase',
    context: context,
  );

  @override
  void setSelectedCountryCode(String code) {
    final _$actionInfo = _$CodCountryPhoneControllerBaseActionController
        .startAction(
          name: 'CodCountryPhoneControllerBase.setSelectedCountryCode',
        );
    try {
      return super.setSelectedCountryCode(code);
    } finally {
      _$CodCountryPhoneControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void resetSelectedCountryCode() {
    final _$actionInfo = _$CodCountryPhoneControllerBaseActionController
        .startAction(
          name: 'CodCountryPhoneControllerBase.resetSelectedCountryCode',
        );
    try {
      return super.resetSelectedCountryCode();
    } finally {
      _$CodCountryPhoneControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
selectedCountryCode: ${selectedCountryCode}
    ''';
  }
}
