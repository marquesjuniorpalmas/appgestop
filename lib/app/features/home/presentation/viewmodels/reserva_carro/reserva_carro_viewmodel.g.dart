// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reserva_carro_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ReservaCarroViewmodel on ReservaCarroViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'ReservaCarroViewmodelBase.isLoading',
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
    name: 'ReservaCarroViewmodelBase.serverError',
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

  late final _$reservasAtom = Atom(
    name: 'ReservaCarroViewmodelBase.reservas',
    context: context,
  );

  @override
  List<ReservaCarroEntity>? get reservas {
    _$reservasAtom.reportRead();
    return super.reservas;
  }

  @override
  set reservas(List<ReservaCarroEntity>? value) {
    _$reservasAtom.reportWrite(value, super.reservas, () {
      super.reservas = value;
    });
  }

  late final _$reservaAtom = Atom(
    name: 'ReservaCarroViewmodelBase.reserva',
    context: context,
  );

  @override
  ReservaCarroEntity? get reserva {
    _$reservaAtom.reportRead();
    return super.reserva;
  }

  @override
  set reserva(ReservaCarroEntity? value) {
    _$reservaAtom.reportWrite(value, super.reserva, () {
      super.reserva = value;
    });
  }

  late final _$currentPageAtom = Atom(
    name: 'ReservaCarroViewmodelBase.currentPage',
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
    name: 'ReservaCarroViewmodelBase.totalPages',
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

  late final _$listAllMeAsyncAction = AsyncAction(
    'ReservaCarroViewmodelBase.listAllMe',
    context: context,
  );

  @override
  Future<void> listAllMe({
    int page = 1,
    String? tipoReserva,
    String? statusReserva,
  }) {
    return _$listAllMeAsyncAction.run(
      () => super.listAllMe(
        page: page,
        tipoReserva: tipoReserva,
        statusReserva: statusReserva,
      ),
    );
  }

  late final _$detailAsyncAction = AsyncAction(
    'ReservaCarroViewmodelBase.detail',
    context: context,
  );

  @override
  Future<void> detail(int data) {
    return _$detailAsyncAction.run(() => super.detail(data));
  }

  late final _$registerAsyncAction = AsyncAction(
    'ReservaCarroViewmodelBase.register',
    context: context,
  );

  @override
  Future<void> register(ReservaCarroRegister data) {
    return _$registerAsyncAction.run(() => super.register(data));
  }

  late final _$updateProofAsyncAction = AsyncAction(
    'ReservaCarroViewmodelBase.updateProof',
    context: context,
  );

  @override
  Future<void> updateProof(ReservaCarroUpdateProof data) {
    return _$updateProofAsyncAction.run(() => super.updateProof(data));
  }

  late final _$updateReturnDateAsyncAction = AsyncAction(
    'ReservaCarroViewmodelBase.updateReturnDate',
    context: context,
  );

  @override
  Future<void> updateReturnDate(ReservaCarroUpdateReturnData data) {
    return _$updateReturnDateAsyncAction.run(
      () => super.updateReturnDate(data),
    );
  }

  late final _$cancelAsyncAction = AsyncAction(
    'ReservaCarroViewmodelBase.cancel',
    context: context,
  );

  @override
  Future<void> cancel(int data) {
    return _$cancelAsyncAction.run(() => super.cancel(data));
  }

  late final _$ReservaCarroViewmodelBaseActionController = ActionController(
    name: 'ReservaCarroViewmodelBase',
    context: context,
  );

  @override
  dynamic cleanReserve() {
    final _$actionInfo = _$ReservaCarroViewmodelBaseActionController
        .startAction(name: 'ReservaCarroViewmodelBase.cleanReserve');
    try {
      return super.cleanReserve();
    } finally {
      _$ReservaCarroViewmodelBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
reservas: ${reservas},
reserva: ${reserva},
currentPage: ${currentPage},
totalPages: ${totalPages}
    ''';
  }
}
