// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contrato_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ContratoController on ContratoControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'ContratoControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'ContratoControllerBase.isServerError',
  )).value;
  Computed<List<ContratoEntity>?>? _$contratosComputed;

  @override
  List<ContratoEntity>? get contratos =>
      (_$contratosComputed ??= Computed<List<ContratoEntity>?>(
        () => super.contratos,
        name: 'ContratoControllerBase.contratos',
      )).value;
  Computed<Uint8List?>? _$pdfFileComputed;

  @override
  Uint8List? get pdfFile => (_$pdfFileComputed ??= Computed<Uint8List?>(
    () => super.pdfFile,
    name: 'ContratoControllerBase.pdfFile',
  )).value;
  Computed<int>? _$currentPageComputed;

  @override
  int get currentPage => (_$currentPageComputed ??= Computed<int>(
    () => super.currentPage,
    name: 'ContratoControllerBase.currentPage',
  )).value;
  Computed<int>? _$totalPagesComputed;

  @override
  int get totalPages => (_$totalPagesComputed ??= Computed<int>(
    () => super.totalPages,
    name: 'ContratoControllerBase.totalPages',
  )).value;

  late final _$listAllMeAsyncAction = AsyncAction(
    'ContratoControllerBase.listAllMe',
    context: context,
  );

  @override
  Future<void> listAllMe({int page = 1}) {
    return _$listAllMeAsyncAction.run(() => super.listAllMe(page: page));
  }

  late final _$changePageAsyncAction = AsyncAction(
    'ContratoControllerBase.changePage',
    context: context,
  );

  @override
  Future<void> changePage(int page) {
    return _$changePageAsyncAction.run(() => super.changePage(page));
  }

  late final _$getPdfByContratoIdAsyncAction = AsyncAction(
    'ContratoControllerBase.getPdfByContratoId',
    context: context,
  );

  @override
  Future<void> getPdfByContratoId(int param) {
    return _$getPdfByContratoIdAsyncAction.run(
      () => super.getPdfByContratoId(param),
    );
  }

  late final _$registerSignatureMeAsyncAction = AsyncAction(
    'ContratoControllerBase.registerSignatureMe',
    context: context,
  );

  @override
  Future<void> registerSignatureMe(ContratoRegisterSignatureParam param) {
    return _$registerSignatureMeAsyncAction.run(
      () => super.registerSignatureMe(param),
    );
  }

  late final _$cleanPDFAsyncAction = AsyncAction(
    'ContratoControllerBase.cleanPDF',
    context: context,
  );

  @override
  Future<void> cleanPDF() {
    return _$cleanPDFAsyncAction.run(() => super.cleanPDF());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
isServerError: ${isServerError},
contratos: ${contratos},
pdfFile: ${pdfFile},
currentPage: ${currentPage},
totalPages: ${totalPages}
    ''';
  }
}
