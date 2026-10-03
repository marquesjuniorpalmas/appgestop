// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notificacao_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$NotificacaoController on NotificacaoControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'NotificacaoControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'NotificacaoControllerBase.isServerError',
  )).value;
  Computed<List<NotificacaoEntity>?>? _$notificationsComputed;

  @override
  List<NotificacaoEntity>? get notifications =>
      (_$notificationsComputed ??= Computed<List<NotificacaoEntity>?>(
        () => super.notifications,
        name: 'NotificacaoControllerBase.notifications',
      )).value;
  Computed<int>? _$lengthComputed;

  @override
  int get length => (_$lengthComputed ??= Computed<int>(
    () => super.length,
    name: 'NotificacaoControllerBase.length',
  )).value;
  Computed<int>? _$lengthNotCheckedComputed;

  @override
  int get lengthNotChecked => (_$lengthNotCheckedComputed ??= Computed<int>(
    () => super.lengthNotChecked,
    name: 'NotificacaoControllerBase.lengthNotChecked',
  )).value;
  Computed<int>? _$currentPageComputed;

  @override
  int get currentPage => (_$currentPageComputed ??= Computed<int>(
    () => super.currentPage,
    name: 'NotificacaoControllerBase.currentPage',
  )).value;
  Computed<int>? _$totalPagesComputed;

  @override
  int get totalPages => (_$totalPagesComputed ??= Computed<int>(
    () => super.totalPages,
    name: 'NotificacaoControllerBase.totalPages',
  )).value;

  late final _$listMeAsyncAction = AsyncAction(
    'NotificacaoControllerBase.listMe',
    context: context,
  );

  @override
  Future<void> listMe({int page = 1}) {
    return _$listMeAsyncAction.run(() => super.listMe(page: page));
  }

  late final _$markAsReadAsyncAction = AsyncAction(
    'NotificacaoControllerBase.markAsRead',
    context: context,
  );

  @override
  Future<void> markAsRead(int param) {
    return _$markAsReadAsyncAction.run(() => super.markAsRead(param));
  }

  late final _$markAllAsReadAsyncAction = AsyncAction(
    'NotificacaoControllerBase.markAllAsRead',
    context: context,
  );

  @override
  Future<void> markAllAsRead({int page = 1}) {
    return _$markAllAsReadAsyncAction.run(
      () => super.markAllAsRead(page: page),
    );
  }

  late final _$changePageAsyncAction = AsyncAction(
    'NotificacaoControllerBase.changePage',
    context: context,
  );

  @override
  Future<void> changePage(int page) {
    return _$changePageAsyncAction.run(() => super.changePage(page));
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
isServerError: ${isServerError},
notifications: ${notifications},
length: ${length},
lengthNotChecked: ${lengthNotChecked},
currentPage: ${currentPage},
totalPages: ${totalPages}
    ''';
  }
}
