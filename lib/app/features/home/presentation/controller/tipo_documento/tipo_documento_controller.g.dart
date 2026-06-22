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
  Computed<List<TipoDocumentoEntity>?>? _$documentTypesComputed;

  @override
  List<TipoDocumentoEntity>? get documentTypes =>
      (_$documentTypesComputed ??= Computed<List<TipoDocumentoEntity>?>(
        () => super.documentTypes,
        name: 'TipoDocumentoControllerBase.documentTypes',
      )).value;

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

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
isServerError: ${isServerError},
documentTypes: ${documentTypes}
    ''';
  }
}
