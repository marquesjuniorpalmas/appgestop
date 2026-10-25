// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tipo_documento_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TipoDocumentoController on TipoDocumentoControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'TipoDocumentoControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'TipoDocumentoControllerBase.isServerError',
  )).value;
  Computed<bool>? _$searchedComputed;

  @override
  bool get searched => (_$searchedComputed ??= Computed<bool>(
    () => super.searched,
    name: 'TipoDocumentoControllerBase.searched',
  )).value;
  Computed<List<TipoDocumentoEntity>?>? _$documentTypesComputed;

  @override
  List<TipoDocumentoEntity>? get documentTypes =>
      (_$documentTypesComputed ??= Computed<List<TipoDocumentoEntity>?>(
        () => super.documentTypes,
        name: 'TipoDocumentoControllerBase.documentTypes',
      )).value;
  Computed<TipoDocumentoGeralEntity?>? _$generalDocumentTypeComputed;

  @override
  TipoDocumentoGeralEntity? get generalDocumentType =>
      (_$generalDocumentTypeComputed ??= Computed<TipoDocumentoGeralEntity?>(
        () => super.generalDocumentType,
        name: 'TipoDocumentoControllerBase.generalDocumentType',
      )).value;

  late final _$selectedTipoPessoaIdAtom = Atom(
    name: 'TipoDocumentoControllerBase.selectedTipoPessoaId',
    context: context,
  );

  @override
  int? get selectedTipoPessoaId {
    _$selectedTipoPessoaIdAtom.reportRead();
    return super.selectedTipoPessoaId;
  }

  @override
  set selectedTipoPessoaId(int? value) {
    _$selectedTipoPessoaIdAtom.reportWrite(
      value,
      super.selectedTipoPessoaId,
      () {
        super.selectedTipoPessoaId = value;
      },
    );
  }

  late final _$selectedTipoPessoaNomeAtom = Atom(
    name: 'TipoDocumentoControllerBase.selectedTipoPessoaNome',
    context: context,
  );

  @override
  String? get selectedTipoPessoaNome {
    _$selectedTipoPessoaNomeAtom.reportRead();
    return super.selectedTipoPessoaNome;
  }

  @override
  set selectedTipoPessoaNome(String? value) {
    _$selectedTipoPessoaNomeAtom.reportWrite(
      value,
      super.selectedTipoPessoaNome,
      () {
        super.selectedTipoPessoaNome = value;
      },
    );
  }

  late final _$listAllActiveByCategoryAsyncAction = AsyncAction(
    'TipoDocumentoControllerBase.listAllActiveByCategory',
    context: context,
  );

  @override
  Future<void> listAllActiveByCategory(String param) {
    return _$listAllActiveByCategoryAsyncAction.run(
      () => super.listAllActiveByCategory(param),
    );
  }

  late final _$generalInformationsAsyncAction = AsyncAction(
    'TipoDocumentoControllerBase.generalInformations',
    context: context,
  );

  @override
  Future<void> generalInformations() {
    return _$generalInformationsAsyncAction.run(
      () => super.generalInformations(),
    );
  }

  late final _$TipoDocumentoControllerBaseActionController = ActionController(
    name: 'TipoDocumentoControllerBase',
    context: context,
  );

  @override
  void getPersonTypeDefault(List<TipoPessoaEntity> tipoPessoas) {
    final _$actionInfo = _$TipoDocumentoControllerBaseActionController
        .startAction(name: 'TipoDocumentoControllerBase.getPersonTypeDefault');
    try {
      return super.getPersonTypeDefault(tipoPessoas);
    } finally {
      _$TipoDocumentoControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clear() {
    final _$actionInfo = _$TipoDocumentoControllerBaseActionController
        .startAction(name: 'TipoDocumentoControllerBase.clear');
    try {
      return super.clear();
    } finally {
      _$TipoDocumentoControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
selectedTipoPessoaId: ${selectedTipoPessoaId},
selectedTipoPessoaNome: ${selectedTipoPessoaNome},
isLoading: ${isLoading},
isServerError: ${isServerError},
searched: ${searched},
documentTypes: ${documentTypes},
generalDocumentType: ${generalDocumentType}
    ''';
  }
}
