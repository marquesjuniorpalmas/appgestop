// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'carro_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CarroViewmodel on CarroViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'CarroViewmodelBase.isLoading',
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
    name: 'CarroViewmodelBase.serverError',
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

  late final _$carCardAtom = Atom(
    name: 'CarroViewmodelBase.carCard',
    context: context,
  );

  @override
  CarroCartaVerdeEntity? get carCard {
    _$carCardAtom.reportRead();
    return super.carCard;
  }

  @override
  set carCard(CarroCartaVerdeEntity? value) {
    _$carCardAtom.reportWrite(value, super.carCard, () {
      super.carCard = value;
    });
  }

  late final _$carsAtom = Atom(
    name: 'CarroViewmodelBase.cars',
    context: context,
  );

  @override
  List<CarroEntity>? get cars {
    _$carsAtom.reportRead();
    return super.cars;
  }

  @override
  set cars(List<CarroEntity>? value) {
    _$carsAtom.reportWrite(value, super.cars, () {
      super.cars = value;
    });
  }

  late final _$currentPageAtom = Atom(
    name: 'CarroViewmodelBase.currentPage',
    context: context,
  );

  @override
  int get currentPage {
    _$currentPageAtom.reportRead();
    return super.currentPage;
  }

  @override
  set currentPage(int value) {
    _$currentPageAtom.reportWrite(value, super.currentPage, () {
      super.currentPage = value;
    });
  }

  late final _$totalPagesAtom = Atom(
    name: 'CarroViewmodelBase.totalPages',
    context: context,
  );

  @override
  int get totalPages {
    _$totalPagesAtom.reportRead();
    return super.totalPages;
  }

  @override
  set totalPages(int value) {
    _$totalPagesAtom.reportWrite(value, super.totalPages, () {
      super.totalPages = value;
    });
  }

  late final _$showCartaVerdeAsyncAction = AsyncAction(
    'CarroViewmodelBase.showCartaVerde',
    context: context,
  );

  @override
  Future<void> showCartaVerde() {
    return _$showCartaVerdeAsyncAction.run(() => super.showCartaVerde());
  }

  late final _$listAllAsyncAction = AsyncAction(
    'CarroViewmodelBase.listAll',
    context: context,
  );

  @override
  Future<void> listAll({int page = 1, int perPage = 10}) {
    return _$listAllAsyncAction.run(
      () => super.listAll(page: page, perPage: perPage),
    );
  }

  late final _$CarroViewmodelBaseActionController = ActionController(
    name: 'CarroViewmodelBase',
    context: context,
  );

  @override
  dynamic clean() {
    final _$actionInfo = _$CarroViewmodelBaseActionController.startAction(
      name: 'CarroViewmodelBase.clean',
    );
    try {
      return super.clean();
    } finally {
      _$CarroViewmodelBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
carCard: ${carCard},
cars: ${cars},
currentPage: ${currentPage},
totalPages: ${totalPages}
    ''';
  }
}
