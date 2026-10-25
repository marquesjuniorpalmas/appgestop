// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tipo_pessoa_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TipoPessoaController on TipoPessoaControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'TipoPessoaControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'TipoPessoaControllerBase.isServerError',
  )).value;
  Computed<List<TipoPessoaEntity>?>? _$tipoPessoasComputed;

  @override
  List<TipoPessoaEntity>? get tipoPessoas =>
      (_$tipoPessoasComputed ??= Computed<List<TipoPessoaEntity>?>(
        () => super.tipoPessoas,
        name: 'TipoPessoaControllerBase.tipoPessoas',
      )).value;

  late final _$listAllActiveAsyncAction = AsyncAction(
    'TipoPessoaControllerBase.listAllActive',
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
tipoPessoas: ${tipoPessoas}
    ''';
  }
}
