// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'extrato_acerto_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ExtratoAcertoViewmodel on ExtratoAcertoViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'ExtratoAcertoViewmodelBase.isLoading',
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
    name: 'ExtratoAcertoViewmodelBase.serverError',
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

  late final _$extratosAtom = Atom(
    name: 'ExtratoAcertoViewmodelBase.extratos',
    context: context,
  );

  @override
  List<ExtratoAcertoEntity>? get extratos {
    _$extratosAtom.reportRead();
    return super.extratos;
  }

  @override
  set extratos(List<ExtratoAcertoEntity>? value) {
    _$extratosAtom.reportWrite(value, super.extratos, () {
      super.extratos = value;
    });
  }

  late final _$currentPageAtom = Atom(
    name: 'ExtratoAcertoViewmodelBase.currentPage',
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
    name: 'ExtratoAcertoViewmodelBase.totalPages',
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

  late final _$pdfFileAtom = Atom(
    name: 'ExtratoAcertoViewmodelBase.pdfFile',
    context: context,
  );

  @override
  Uint8List? get pdfFile {
    _$pdfFileAtom.reportRead();
    return super.pdfFile;
  }

  @override
  set pdfFile(Uint8List? value) {
    _$pdfFileAtom.reportWrite(value, super.pdfFile, () {
      super.pdfFile = value;
    });
  }

  late final _$listMeAsyncAction = AsyncAction(
    'ExtratoAcertoViewmodelBase.listMe',
    context: context,
  );

  @override
  Future<void> listMe({int page = 1}) {
    return _$listMeAsyncAction.run(() => super.listMe(page: page));
  }

  late final _$getPdfByAcertoIdAsyncAction = AsyncAction(
    'ExtratoAcertoViewmodelBase.getPdfByAcertoId',
    context: context,
  );

  @override
  Future<void> getPdfByAcertoId(int param) {
    return _$getPdfByAcertoIdAsyncAction.run(
      () => super.getPdfByAcertoId(param),
    );
  }

  late final _$ExtratoAcertoViewmodelBaseActionController = ActionController(
    name: 'ExtratoAcertoViewmodelBase',
    context: context,
  );

  @override
  dynamic cleanPDF() {
    final _$actionInfo = _$ExtratoAcertoViewmodelBaseActionController
        .startAction(name: 'ExtratoAcertoViewmodelBase.cleanPDF');
    try {
      return super.cleanPDF();
    } finally {
      _$ExtratoAcertoViewmodelBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
extratos: ${extratos},
currentPage: ${currentPage},
totalPages: ${totalPages},
pdfFile: ${pdfFile}
    ''';
  }
}
