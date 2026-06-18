// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'select_input_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SelectInputController on SelectInputControllerBase, Store {
  late final _$valueItemAtom = Atom(
    name: 'SelectInputControllerBase.valueItem',
    context: context,
  );

  @override
  dynamic get valueItem {
    _$valueItemAtom.reportRead();
    return super.valueItem;
  }

  @override
  set valueItem(dynamic value) {
    _$valueItemAtom.reportWrite(value, super.valueItem, () {
      super.valueItem = value;
    });
  }

  late final _$SelectInputControllerBaseActionController = ActionController(
    name: 'SelectInputControllerBase',
    context: context,
  );

  @override
  void selectItem(dynamic newValueItem) {
    final _$actionInfo = _$SelectInputControllerBaseActionController
        .startAction(name: 'SelectInputControllerBase.selectItem');
    try {
      return super.selectItem(newValueItem);
    } finally {
      _$SelectInputControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clear() {
    final _$actionInfo = _$SelectInputControllerBaseActionController
        .startAction(name: 'SelectInputControllerBase.clear');
    try {
      return super.clear();
    } finally {
      _$SelectInputControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
valueItem: ${valueItem}
    ''';
  }
}
