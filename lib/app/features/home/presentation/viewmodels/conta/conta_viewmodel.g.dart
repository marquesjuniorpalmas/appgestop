// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conta_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ContaViewmodel on ContaViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'ContaViewmodelBase.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$serverErrorAtom = Atom(
    name: 'ContaViewmodelBase.serverError',
    context: context,
  );

  @override
  bool get serverError {
    _$serverErrorAtom.reportRead();
    return super.serverError;
  }

  @override
  set serverError(bool value) {
    _$serverErrorAtom.reportWrite(value, super.serverError, () {
      super.serverError = value;
    });
  }

  late final _$contaReadIaParamAtom = Atom(
    name: 'ContaViewmodelBase.contaReadIaParam',
    context: context,
  );

  @override
  ContaReadIaParam? get contaReadIaParam {
    _$contaReadIaParamAtom.reportRead();
    return super.contaReadIaParam;
  }

  @override
  set contaReadIaParam(ContaReadIaParam? value) {
    _$contaReadIaParamAtom.reportWrite(value, super.contaReadIaParam, () {
      super.contaReadIaParam = value;
    });
  }

  late final _$readDocsIaAsyncAction = AsyncAction(
    'ContaViewmodelBase.readDocsIa',
    context: context,
  );

  @override
  Future<void> readDocsIa(File data) {
    return _$readDocsIaAsyncAction.run(() => super.readDocsIa(data));
  }

  late final _$clearAsyncAction = AsyncAction(
    'ContaViewmodelBase.clear',
    context: context,
  );

  @override
  Future<void> clear() {
    return _$clearAsyncAction.run(() => super.clear());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
contaReadIaParam: ${contaReadIaParam}
    ''';
  }
}
