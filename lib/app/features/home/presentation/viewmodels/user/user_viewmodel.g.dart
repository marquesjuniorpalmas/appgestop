// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$UserViewmodel on UserViewmodelBase, Store {
  late final _$userAtom = Atom(
    name: 'UserViewmodelBase.user',
    context: context,
  );

  @override
  UserEntity? get user {
    _$userAtom.reportRead();
    return super.user;
  }

  @override
  set user(UserEntity? value) {
    _$userAtom.reportWrite(value, super.user, () {
      super.user = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: 'UserViewmodelBase.isLoading',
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
    name: 'UserViewmodelBase.serverError',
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

  late final _$detailsAsyncAction = AsyncAction(
    'UserViewmodelBase.details',
    context: context,
  );

  @override
  Future<void> details() {
    return _$detailsAsyncAction.run(() => super.details());
  }

  late final _$updatePlayerIdAsyncAction = AsyncAction(
    'UserViewmodelBase.updatePlayerId',
    context: context,
  );

  @override
  Future<void> updatePlayerId(UpdatePlayerIdParam param) {
    return _$updatePlayerIdAsyncAction.run(() => super.updatePlayerId(param));
  }

  late final _$UserViewmodelBaseActionController = ActionController(
    name: 'UserViewmodelBase',
    context: context,
  );

  @override
  void clean() {
    final _$actionInfo = _$UserViewmodelBaseActionController.startAction(
      name: 'UserViewmodelBase.clean',
    );
    try {
      return super.clean();
    } finally {
      _$UserViewmodelBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
user: ${user},
isLoading: ${isLoading},
serverError: ${serverError}
    ''';
  }
}
