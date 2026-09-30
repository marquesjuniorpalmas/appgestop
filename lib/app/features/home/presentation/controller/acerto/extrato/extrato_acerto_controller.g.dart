// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'extrato_acerto_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ExtratoAcertoController on ExtratoAcertoControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'ExtratoAcertoControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'ExtratoAcertoControllerBase.isServerError',
  )).value;
  Computed<List<ExtratoAcertoEntity>?>? _$extratosComputed;

  @override
  List<ExtratoAcertoEntity>? get extratos =>
      (_$extratosComputed ??= Computed<List<ExtratoAcertoEntity>?>(
        () => super.extratos,
        name: 'ExtratoAcertoControllerBase.extratos',
      )).value;
  Computed<Uint8List?>? _$pdfFileComputed;

  @override
  Uint8List? get pdfFile => (_$pdfFileComputed ??= Computed<Uint8List?>(
    () => super.pdfFile,
    name: 'ExtratoAcertoControllerBase.pdfFile',
  )).value;
  Computed<int>? _$currentPageComputed;

  @override
  int get currentPage => (_$currentPageComputed ??= Computed<int>(
    () => super.currentPage,
    name: 'ExtratoAcertoControllerBase.currentPage',
  )).value;
  Computed<int>? _$totalPagesComputed;

  @override
  int get totalPages => (_$totalPagesComputed ??= Computed<int>(
    () => super.totalPages,
    name: 'ExtratoAcertoControllerBase.totalPages',
  )).value;

  late final _$listAllMeAsyncAction = AsyncAction(
    'ExtratoAcertoControllerBase.listAllMe',
    context: context,
  );

  @override
  Future<void> listAllMe({int page = 1}) {
    return _$listAllMeAsyncAction.run(() => super.listAllMe(page: page));
  }

  late final _$changePageAsyncAction = AsyncAction(
    'ExtratoAcertoControllerBase.changePage',
    context: context,
  );

  @override
  Future<void> changePage(int page) {
    return _$changePageAsyncAction.run(() => super.changePage(page));
  }

  late final _$getPdfByAcertoIdAsyncAction = AsyncAction(
    'ExtratoAcertoControllerBase.getPdfByAcertoId',
    context: context,
  );

  @override
  Future<void> getPdfByAcertoId(int param) {
    return _$getPdfByAcertoIdAsyncAction.run(
      () => super.getPdfByAcertoId(param),
    );
  }

  late final _$cleanPDFAsyncAction = AsyncAction(
    'ExtratoAcertoControllerBase.cleanPDF',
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
extratos: ${extratos},
pdfFile: ${pdfFile},
currentPage: ${currentPage},
totalPages: ${totalPages}
    ''';
  }
}
