// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pessoa_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PessoaController on PessoaControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'PessoaControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'PessoaControllerBase.isServerError',
  )).value;
  Computed<PessoaEntity?>? _$personComputed;

  @override
  PessoaEntity? get person => (_$personComputed ??= Computed<PessoaEntity?>(
    () => super.person,
    name: 'PessoaControllerBase.person',
  )).value;
  Computed<PessoaEntity?>? _$fleetPersonComputed;

  @override
  PessoaEntity? get fleetPerson =>
      (_$fleetPersonComputed ??= Computed<PessoaEntity?>(
        () => super.fleetPerson,
        name: 'PessoaControllerBase.fleetPerson',
      )).value;

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
isServerError: ${isServerError},
person: ${person},
fleetPerson: ${fleetPerson}
    ''';
  }
}
