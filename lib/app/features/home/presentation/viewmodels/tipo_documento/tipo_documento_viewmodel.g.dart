// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tipo_documento_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TipoDocumentoViewmodel on TipoDocumentoViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'TipoDocumentoViewmodelBase.isLoading',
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
    name: 'TipoDocumentoViewmodelBase.serverError',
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

  late final _$searchedAtom = Atom(
    name: 'TipoDocumentoViewmodelBase.searched',
    context: context,
  );

  @override
  bool get searched {
    _$searchedAtom.reportRead();
    return super.searched;
  }

  @override
  set searched(bool value) {
    _$searchedAtom.reportWrite(value, super.searched, () {
      super.searched = value;
    });
  }

  late final _$documentTypesAtom = Atom(
    name: 'TipoDocumentoViewmodelBase.documentTypes',
    context: context,
  );

  @override
  List<TipoDocumentoEntity>? get documentTypes {
    _$documentTypesAtom.reportRead();
    return super.documentTypes;
  }

  @override
  set documentTypes(List<TipoDocumentoEntity>? value) {
    _$documentTypesAtom.reportWrite(value, super.documentTypes, () {
      super.documentTypes = value;
    });
  }

  late final _$generalDocumentTypeAtom = Atom(
    name: 'TipoDocumentoViewmodelBase.generalDocumentType',
    context: context,
  );

  @override
  TipoDocumentoGeralEntity? get generalDocumentType {
    _$generalDocumentTypeAtom.reportRead();
    return super.generalDocumentType;
  }

  @override
  set generalDocumentType(TipoDocumentoGeralEntity? value) {
    _$generalDocumentTypeAtom.reportWrite(value, super.generalDocumentType, () {
      super.generalDocumentType = value;
    });
  }

  late final _$listAllActiveByCategoryAsyncAction = AsyncAction(
    'TipoDocumentoViewmodelBase.listAllActiveByCategory',
    context: context,
  );

  @override
  Future<void> listAllActiveByCategory(String param) {
    return _$listAllActiveByCategoryAsyncAction.run(
      () => super.listAllActiveByCategory(param),
    );
  }

  late final _$generalInformationsAsyncAction = AsyncAction(
    'TipoDocumentoViewmodelBase.generalInformations',
    context: context,
  );

  @override
  Future<void> generalInformations() {
    return _$generalInformationsAsyncAction.run(
      () => super.generalInformations(),
    );
  }

  late final _$TipoDocumentoViewmodelBaseActionController = ActionController(
    name: 'TipoDocumentoViewmodelBase',
    context: context,
  );

  @override
  void clear() {
    final _$actionInfo = _$TipoDocumentoViewmodelBaseActionController
        .startAction(name: 'TipoDocumentoViewmodelBase.clear');
    try {
      return super.clear();
    } finally {
      _$TipoDocumentoViewmodelBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
searched: ${searched},
documentTypes: ${documentTypes},
generalDocumentType: ${generalDocumentType}
    ''';
  }
}
