// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notificacao_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$NotificacaoViewmodel on NotificacaoViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'NotificacaoViewmodelBase.isLoading',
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
    name: 'NotificacaoViewmodelBase.serverError',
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

  late final _$notificationsAtom = Atom(
    name: 'NotificacaoViewmodelBase.notifications',
    context: context,
  );

  @override
  List<NotificacaoEntity>? get notifications {
    _$notificationsAtom.reportRead();
    return super.notifications;
  }

  @override
  set notifications(List<NotificacaoEntity>? value) {
    _$notificationsAtom.reportWrite(value, super.notifications, () {
      super.notifications = value;
    });
  }

  late final _$listMeAsyncAction = AsyncAction(
    'NotificacaoViewmodelBase.listMe',
    context: context,
  );

  @override
  Future<void> listMe() {
    return _$listMeAsyncAction.run(() => super.listMe());
  }

  late final _$markAsReadAsyncAction = AsyncAction(
    'NotificacaoViewmodelBase.markAsRead',
    context: context,
  );

  @override
  Future<void> markAsRead(int param) {
    return _$markAsReadAsyncAction.run(() => super.markAsRead(param));
  }

  late final _$markAllAsReadAsyncAction = AsyncAction(
    'NotificacaoViewmodelBase.markAllAsRead',
    context: context,
  );

  @override
  Future<void> markAllAsRead() {
    return _$markAllAsReadAsyncAction.run(() => super.markAllAsRead());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
notifications: ${notifications}
    ''';
  }
}
