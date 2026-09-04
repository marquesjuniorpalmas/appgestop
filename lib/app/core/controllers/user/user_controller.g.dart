// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$UserController on UserControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'UserControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'UserControllerBase.isServerError',
  )).value;
  Computed<UserEntity?>? _$userComputed;

  @override
  UserEntity? get user => (_$userComputed ??= Computed<UserEntity?>(
    () => super.user,
    name: 'UserControllerBase.user',
  )).value;
  Computed<bool>? _$hasPlayerIdComputed;

  @override
  bool get hasPlayerId => (_$hasPlayerIdComputed ??= Computed<bool>(
    () => super.hasPlayerId,
    name: 'UserControllerBase.hasPlayerId',
  )).value;

  late final _$detailsAsyncAction = AsyncAction(
    'UserControllerBase.details',
    context: context,
  );

  @override
  Future<void> details() {
    return _$detailsAsyncAction.run(() => super.details());
  }

  late final _$cleanAsyncAction = AsyncAction(
    'UserControllerBase.clean',
    context: context,
  );

  @override
  Future<void> clean() {
    return _$cleanAsyncAction.run(() => super.clean());
  }

  late final _$syncPlayerIdByNotificationAsyncAction = AsyncAction(
    'UserControllerBase.syncPlayerIdByNotification',
    context: context,
  );

  @override
  Future<void> syncPlayerIdByNotification() {
    return _$syncPlayerIdByNotificationAsyncAction.run(
      () => super.syncPlayerIdByNotification(),
    );
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
isServerError: ${isServerError},
user: ${user},
hasPlayerId: ${hasPlayerId}
    ''';
  }
}
