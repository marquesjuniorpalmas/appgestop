// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categoria_tipo_documento_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CategoriaTipoDocumentoViewmodel
    on CategoriaTipoDocumentoViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'CategoriaTipoDocumentoViewmodelBase.isLoading',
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
    name: 'CategoriaTipoDocumentoViewmodelBase.serverError',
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

  late final _$categoryDocumentTypesAtom = Atom(
    name: 'CategoriaTipoDocumentoViewmodelBase.categoryDocumentTypes',
    context: context,
  );

  @override
  List<CategoriaTipoDocumentoEntity>? get categoryDocumentTypes {
    _$categoryDocumentTypesAtom.reportRead();
    return super.categoryDocumentTypes;
  }

  @override
  set categoryDocumentTypes(List<CategoriaTipoDocumentoEntity>? value) {
    _$categoryDocumentTypesAtom.reportWrite(
      value,
      super.categoryDocumentTypes,
      () {
        super.categoryDocumentTypes = value;
      },
    );
  }

  late final _$listAllActiveAsyncAction = AsyncAction(
    'CategoriaTipoDocumentoViewmodelBase.listAllActive',
    context: context,
  );

  @override
  Future<void> listAllActive() {
    return _$listAllActiveAsyncAction.run(() => super.listAllActive());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
categoryDocumentTypes: ${categoryDocumentTypes}
    ''';
  }
}
