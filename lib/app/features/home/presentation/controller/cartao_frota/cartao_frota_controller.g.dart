// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cartao_frota_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CartaoFrotaController on CartaoFrotaControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'CartaoFrotaControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'CartaoFrotaControllerBase.isServerError',
  )).value;
  Computed<List<CartaoFrotaEntity>?>? _$fleetCardsComputed;

  @override
  List<CartaoFrotaEntity>? get fleetCards =>
      (_$fleetCardsComputed ??= Computed<List<CartaoFrotaEntity>?>(
        () => super.fleetCards,
        name: 'CartaoFrotaControllerBase.fleetCards',
      )).value;

  late final _$listMeAsyncAction = AsyncAction(
    'CartaoFrotaControllerBase.listMe',
    context: context,
  );

  @override
  Future<void> listMe() {
    return _$listMeAsyncAction.run(() => super.listMe());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
isServerError: ${isServerError},
fleetCards: ${fleetCards}
    ''';
  }
}
