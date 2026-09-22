// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'url_files_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$UrlFilesController on UrlFilesControllerBase, Store {
  late final _$currentUrlAtom = Atom(
    name: 'UrlFilesControllerBase.currentUrl',
    context: context,
  );

  @override
  String get currentUrl {
    _$currentUrlAtom.reportRead();
    return super.currentUrl;
  }

  @override
  set currentUrl(String value) {
    _$currentUrlAtom.reportWrite(value, super.currentUrl, () {
      super.currentUrl = value;
    });
  }

  late final _$isUsingFallbackAtom = Atom(
    name: 'UrlFilesControllerBase.isUsingFallback',
    context: context,
  );

  @override
  bool get isUsingFallback {
    _$isUsingFallbackAtom.reportRead();
    return super.isUsingFallback;
  }

  @override
  set isUsingFallback(bool value) {
    _$isUsingFallbackAtom.reportWrite(value, super.isUsingFallback, () {
      super.isUsingFallback = value;
    });
  }

  late final _$UrlFilesControllerBaseActionController = ActionController(
    name: 'UrlFilesControllerBase',
    context: context,
  );

  @override
  void tryFallbackUrl() {
    final _$actionInfo = _$UrlFilesControllerBaseActionController.startAction(
      name: 'UrlFilesControllerBase.tryFallbackUrl',
    );
    try {
      return super.tryFallbackUrl();
    } finally {
      _$UrlFilesControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void reset() {
    final _$actionInfo = _$UrlFilesControllerBaseActionController.startAction(
      name: 'UrlFilesControllerBase.reset',
    );
    try {
      return super.reset();
    } finally {
      _$UrlFilesControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
currentUrl: ${currentUrl},
isUsingFallback: ${isUsingFallback}
    ''';
  }
}
