// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contrato_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ContratoViewmodel on ContratoViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'ContratoViewmodelBase.isLoading',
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
    name: 'ContratoViewmodelBase.serverError',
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

  late final _$contratosAtom = Atom(
    name: 'ContratoViewmodelBase.contratos',
    context: context,
  );

  @override
  List<ContratoEntity>? get contratos {
    _$contratosAtom.reportRead();
    return super.contratos;
  }

  @override
  set contratos(List<ContratoEntity>? value) {
    _$contratosAtom.reportWrite(value, super.contratos, () {
      super.contratos = value;
    });
  }

  late final _$pdfFileAtom = Atom(
    name: 'ContratoViewmodelBase.pdfFile',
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

  late final _$currentPageAtom = Atom(
    name: 'ContratoViewmodelBase.currentPage',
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
    name: 'ContratoViewmodelBase.totalPages',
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

  late final _$listMeAsyncAction = AsyncAction(
    'ContratoViewmodelBase.listMe',
    context: context,
  );

  @override
  Future<void> listMe({int page = 1}) {
    return _$listMeAsyncAction.run(() => super.listMe(page: page));
  }

  late final _$getPdfByContratoIdAsyncAction = AsyncAction(
    'ContratoViewmodelBase.getPdfByContratoId',
    context: context,
  );

  @override
  Future<void> getPdfByContratoId(int param) {
    return _$getPdfByContratoIdAsyncAction.run(
      () => super.getPdfByContratoId(param),
    );
  }

  late final _$registerSignatureMeAsyncAction = AsyncAction(
    'ContratoViewmodelBase.registerSignatureMe',
    context: context,
  );

  @override
  Future<void> registerSignatureMe(ContratoRegisterSignatureParam param) {
    return _$registerSignatureMeAsyncAction.run(
      () => super.registerSignatureMe(param),
    );
  }

  late final _$ContratoViewmodelBaseActionController = ActionController(
    name: 'ContratoViewmodelBase',
    context: context,
  );

  @override
  dynamic cleanPDF() {
    final _$actionInfo = _$ContratoViewmodelBaseActionController.startAction(
      name: 'ContratoViewmodelBase.cleanPDF',
    );
    try {
      return super.cleanPDF();
    } finally {
      _$ContratoViewmodelBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
contratos: ${contratos},
pdfFile: ${pdfFile},
currentPage: ${currentPage},
totalPages: ${totalPages}
    ''';
  }
}
