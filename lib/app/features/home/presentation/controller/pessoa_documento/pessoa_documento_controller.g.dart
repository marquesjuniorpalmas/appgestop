// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pessoa_documento_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PessoaDocumentoController on PessoaDocumentoControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'PessoaDocumentoControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'PessoaDocumentoControllerBase.isServerError',
  )).value;
  Computed<List<PessoaDocumentoEntity>?>? _$personDocumentsComputed;

  @override
  List<PessoaDocumentoEntity>? get personDocuments =>
      (_$personDocumentsComputed ??= Computed<List<PessoaDocumentoEntity>?>(
        () => super.personDocuments,
        name: 'PessoaDocumentoControllerBase.personDocuments',
      )).value;
  Computed<List<PessoaDocumentoEntity>?>? _$personDocumentsActivedComputed;

  @override
  List<PessoaDocumentoEntity>? get personDocumentsActived =>
      (_$personDocumentsActivedComputed ??=
              Computed<List<PessoaDocumentoEntity>?>(
                () => super.personDocumentsActived,
                name: 'PessoaDocumentoControllerBase.personDocumentsActived',
              ))
          .value;
  Computed<int>? _$currentPageComputed;

  @override
  int get currentPage => (_$currentPageComputed ??= Computed<int>(
    () => super.currentPage,
    name: 'PessoaDocumentoControllerBase.currentPage',
  )).value;
  Computed<int>? _$totalPagesComputed;

  @override
  int get totalPages => (_$totalPagesComputed ??= Computed<int>(
    () => super.totalPages,
    name: 'PessoaDocumentoControllerBase.totalPages',
  )).value;

  late final _$registerMeAsyncAction = AsyncAction(
    'PessoaDocumentoControllerBase.registerMe',
    context: context,
  );

  @override
  Future<void> registerMe(PessoaDocumentoRegisterParam params) {
    return _$registerMeAsyncAction.run(() => super.registerMe(params));
  }

  late final _$listMeAsyncAction = AsyncAction(
    'PessoaDocumentoControllerBase.listMe',
    context: context,
  );

  @override
  Future<void> listMe({int page = 1}) {
    return _$listMeAsyncAction.run(() => super.listMe(page: page));
  }

  late final _$changePageAsyncAction = AsyncAction(
    'PessoaDocumentoControllerBase.changePage',
    context: context,
  );

  @override
  Future<void> changePage(int page) {
    return _$changePageAsyncAction.run(() => super.changePage(page));
  }

  late final _$listMeActivedAsyncAction = AsyncAction(
    'PessoaDocumentoControllerBase.listMeActived',
    context: context,
  );

  @override
  Future<void> listMeActived() {
    return _$listMeActivedAsyncAction.run(() => super.listMeActived());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
isServerError: ${isServerError},
personDocuments: ${personDocuments},
personDocumentsActived: ${personDocumentsActived},
currentPage: ${currentPage},
totalPages: ${totalPages}
    ''';
  }
}
