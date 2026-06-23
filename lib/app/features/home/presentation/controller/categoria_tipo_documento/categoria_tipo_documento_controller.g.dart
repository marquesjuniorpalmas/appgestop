// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categoria_tipo_documento_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CategoriaTipoDocumentoController
    on CategoriaTipoDocumentoControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'CategoriaTipoDocumentoControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'CategoriaTipoDocumentoControllerBase.isServerError',
  )).value;
  Computed<List<CategoriaTipoDocumentoEntity>?>?
  _$categoryDocumentTypesComputed;

  @override
  List<CategoriaTipoDocumentoEntity>? get categoryDocumentTypes =>
      (_$categoryDocumentTypesComputed ??=
              Computed<List<CategoriaTipoDocumentoEntity>?>(
                () => super.categoryDocumentTypes,
                name:
                    'CategoriaTipoDocumentoControllerBase.categoryDocumentTypes',
              ))
          .value;

  late final _$listAllActiveAsyncAction = AsyncAction(
    'CategoriaTipoDocumentoControllerBase.listAllActive',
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
isServerError: ${isServerError},
categoryDocumentTypes: ${categoryDocumentTypes}
    ''';
  }
}
