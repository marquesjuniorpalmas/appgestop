// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pessoa_documento_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PessoaDocumentoViewmodel on PessoaDocumentoViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'PessoaDocumentoViewmodelBase.isLoading',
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
    name: 'PessoaDocumentoViewmodelBase.serverError',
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

  late final _$registerMeAsyncAction = AsyncAction(
    'PessoaDocumentoViewmodelBase.registerMe',
    context: context,
  );

  @override
  Future<void> registerMe(PessoaDocumentoRegisterParam data) {
    return _$registerMeAsyncAction.run(() => super.registerMe(data));
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError}
    ''';
  }
}
