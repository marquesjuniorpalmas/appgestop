// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_banner_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HomeBannerController on HomeBannerControllerBase, Store {
  late final _$currentIndexAtom = Atom(
    name: 'HomeBannerControllerBase.currentIndex',
    context: context,
  );

  @override
  int get currentIndex {
    _$currentIndexAtom.reportRead();
    return super.currentIndex;
  }

  @override
  set currentIndex(int value) {
    _$currentIndexAtom.reportWrite(value, super.currentIndex, () {
      super.currentIndex = value;
    });
  }

  late final _$HomeBannerControllerBaseActionController = ActionController(
    name: 'HomeBannerControllerBase',
    context: context,
  );

  @override
  void setCurrentIndex(int index) {
    final _$actionInfo = _$HomeBannerControllerBaseActionController.startAction(
      name: 'HomeBannerControllerBase.setCurrentIndex',
    );
    try {
      return super.setCurrentIndex(index);
    } finally {
      _$HomeBannerControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
currentIndex: ${currentIndex}
    ''';
  }
}
