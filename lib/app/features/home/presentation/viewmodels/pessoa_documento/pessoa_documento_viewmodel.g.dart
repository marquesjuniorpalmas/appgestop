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

  late final _$personDocumentsAtom = Atom(
    name: 'PessoaDocumentoViewmodelBase.personDocuments',
    context: context,
  );

  @override
  List<PessoaDocumentoEntity>? get personDocuments {
    _$personDocumentsAtom.reportRead();
    return super.personDocuments;
  }

  @override
  set personDocuments(List<PessoaDocumentoEntity>? value) {
    _$personDocumentsAtom.reportWrite(value, super.personDocuments, () {
      super.personDocuments = value;
    });
  }

  late final _$personDocumentsActivedAtom = Atom(
    name: 'PessoaDocumentoViewmodelBase.personDocumentsActived',
    context: context,
  );

  @override
  List<PessoaDocumentoEntity>? get personDocumentsActived {
    _$personDocumentsActivedAtom.reportRead();
    return super.personDocumentsActived;
  }

  @override
  set personDocumentsActived(List<PessoaDocumentoEntity>? value) {
    _$personDocumentsActivedAtom.reportWrite(
      value,
      super.personDocumentsActived,
      () {
        super.personDocumentsActived = value;
      },
    );
  }

  late final _$currentPageAtom = Atom(
    name: 'PessoaDocumentoViewmodelBase.currentPage',
    context: context,
  );

  @override
  int get currentPage {
    _$currentPageAtom.reportRead();
    return super.currentPage;
  }

  @override
  set currentPage(int value) {
    _$currentPageAtom.reportWrite(value, super.currentPage, () {
      super.currentPage = value;
    });
  }

  late final _$totalPagesAtom = Atom(
    name: 'PessoaDocumentoViewmodelBase.totalPages',
    context: context,
  );

  @override
  int get totalPages {
    _$totalPagesAtom.reportRead();
    return super.totalPages;
  }

  @override
  set totalPages(int value) {
    _$totalPagesAtom.reportWrite(value, super.totalPages, () {
      super.totalPages = value;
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

  late final _$listMeAsyncAction = AsyncAction(
    'PessoaDocumentoViewmodelBase.listMe',
    context: context,
  );

  @override
  Future<void> listMe({int page = 1}) {
    return _$listMeAsyncAction.run(() => super.listMe(page: page));
  }

  late final _$listMeActivedAsyncAction = AsyncAction(
    'PessoaDocumentoViewmodelBase.listMeActived',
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
serverError: ${serverError},
personDocuments: ${personDocuments},
personDocumentsActived: ${personDocumentsActived},
currentPage: ${currentPage},
totalPages: ${totalPages}
    ''';
  }
}
