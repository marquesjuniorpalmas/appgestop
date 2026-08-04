// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AuthViewmodel on AuthViewmodelBase, Store {
  late final _$tokenAtom = Atom(
    name: 'AuthViewmodelBase.token',
    context: context,
  );

  @override
  String? get token {
    _$tokenAtom.reportRead();
    return super.token;
  }

  @override
  set token(String? value) {
    _$tokenAtom.reportWrite(value, super.token, () {
      super.token = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: 'AuthViewmodelBase.isLoading',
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
    name: 'AuthViewmodelBase.serverError',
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

  late final _$loginAsyncAction = AsyncAction(
    'AuthViewmodelBase.login',
    context: context,
  );

  @override
  Future<void> login(AuthLoginParam data) {
    return _$loginAsyncAction.run(() => super.login(data));
  }

  late final _$loadTokenAsyncAction = AsyncAction(
    'AuthViewmodelBase.loadToken',
    context: context,
  );

  @override
  Future<void> loadToken() {
    return _$loadTokenAsyncAction.run(() => super.loadToken());
  }

  late final _$logoutAsyncAction = AsyncAction(
    'AuthViewmodelBase.logout',
    context: context,
  );

  @override
  Future<void> logout() {
    return _$logoutAsyncAction.run(() => super.logout());
  }

  late final _$registerAsyncAction = AsyncAction(
    'AuthViewmodelBase.register',
    context: context,
  );

  @override
  Future<void> register(AuthRegisterParam data) {
    return _$registerAsyncAction.run(() => super.register(data));
  }

  late final _$deleteAccountAsyncAction = AsyncAction(
    'AuthViewmodelBase.deleteAccount',
    context: context,
  );

  @override
  Future<void> deleteAccount() {
    return _$deleteAccountAsyncAction.run(() => super.deleteAccount());
  }

  @override
  String toString() {
    return '''
token: ${token},
isLoading: ${isLoading},
serverError: ${serverError}
    ''';
  }
}
