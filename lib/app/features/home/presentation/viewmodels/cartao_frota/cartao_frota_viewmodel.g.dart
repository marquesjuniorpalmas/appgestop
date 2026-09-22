// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cartao_frota_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CartaoFrotaViewmodel on CartaoFrotaViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'CartaoFrotaViewmodelBase.isLoading',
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
    name: 'CartaoFrotaViewmodelBase.serverError',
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

  late final _$fleetCardsAtom = Atom(
    name: 'CartaoFrotaViewmodelBase.fleetCards',
    context: context,
  );

  @override
  List<CartaoFrotaEntity>? get fleetCards {
    _$fleetCardsAtom.reportRead();
    return super.fleetCards;
  }

  @override
  set fleetCards(List<CartaoFrotaEntity>? value) {
    _$fleetCardsAtom.reportWrite(value, super.fleetCards, () {
      super.fleetCards = value;
    });
  }

  late final _$listMeAsyncAction = AsyncAction(
    'CartaoFrotaViewmodelBase.listMe',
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
serverError: ${serverError},
fleetCards: ${fleetCards}
    ''';
  }
}
