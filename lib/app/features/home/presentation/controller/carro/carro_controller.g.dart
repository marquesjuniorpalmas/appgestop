// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'carro_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CarroController on CarroControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'CarroControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'CarroControllerBase.isServerError',
  )).value;
  Computed<CarroCartaVerdeEntity?>? _$carCardComputed;

  @override
  CarroCartaVerdeEntity? get carCard =>
      (_$carCardComputed ??= Computed<CarroCartaVerdeEntity?>(
        () => super.carCard,
        name: 'CarroControllerBase.carCard',
      )).value;
  Computed<List<CarroEntity>?>? _$carsComputed;

  @override
  List<CarroEntity>? get cars =>
      (_$carsComputed ??= Computed<List<CarroEntity>?>(
        () => super.cars,
        name: 'CarroControllerBase.cars',
      )).value;
  Computed<int>? _$currentPageComputed;

  @override
  int get currentPage => (_$currentPageComputed ??= Computed<int>(
    () => super.currentPage,
    name: 'CarroControllerBase.currentPage',
  )).value;
  Computed<int>? _$totalPagesComputed;

  @override
  int get totalPages => (_$totalPagesComputed ??= Computed<int>(
    () => super.totalPages,
    name: 'CarroControllerBase.totalPages',
  )).value;

  late final _$listAllAsyncAction = AsyncAction(
    'CarroControllerBase.listAll',
    context: context,
  );

  @override
  Future<void> listAll({int page = 1, int perPage = 10}) {
    return _$listAllAsyncAction.run(
      () => super.listAll(page: page, perPage: perPage),
    );
  }

  late final _$changePageAsyncAction = AsyncAction(
    'CarroControllerBase.changePage',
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
carCard: ${carCard},
cars: ${cars},
currentPage: ${currentPage},
totalPages: ${totalPages}
    ''';
  }
}
