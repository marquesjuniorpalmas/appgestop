// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bancario_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$BancarioController on BancarioControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'BancarioControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'BancarioControllerBase.isServerError',
  )).value;
  Computed<BancarioEntity?>? _$bankComputed;

  @override
  BancarioEntity? get bank => (_$bankComputed ??= Computed<BancarioEntity?>(
    () => super.bank,
    name: 'BancarioControllerBase.bank',
  )).value;

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
isServerError: ${isServerError},
bank: ${bank}
    ''';
  }
}
