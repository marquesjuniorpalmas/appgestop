// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reserva_carro_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ReservaCarroController on ReservaCarroControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'ReservaCarroControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'ReservaCarroControllerBase.isServerError',
  )).value;
  Computed<List<ReservaCarroEntity>?>? _$reservasComputed;

  @override
  List<ReservaCarroEntity>? get reservas =>
      (_$reservasComputed ??= Computed<List<ReservaCarroEntity>?>(
        () => super.reservas,
        name: 'ReservaCarroControllerBase.reservas',
      )).value;
  Computed<ReservaCarroEntity?>? _$reservaComputed;

  @override
  ReservaCarroEntity? get reserva =>
      (_$reservaComputed ??= Computed<ReservaCarroEntity?>(
        () => super.reserva,
        name: 'ReservaCarroControllerBase.reserva',
      )).value;
  Computed<int>? _$currentPageComputed;

  @override
  int get currentPage => (_$currentPageComputed ??= Computed<int>(
    () => super.currentPage,
    name: 'ReservaCarroControllerBase.currentPage',
  )).value;
  Computed<int>? _$totalPagesComputed;

  @override
  int get totalPages => (_$totalPagesComputed ??= Computed<int>(
    () => super.totalPages,
    name: 'ReservaCarroControllerBase.totalPages',
  )).value;

  late final _$selectedStatusAtom = Atom(
    name: 'ReservaCarroControllerBase.selectedStatus',
    context: context,
  );

  @override
  String? get selectedStatus {
    _$selectedStatusAtom.reportRead();
    return super.selectedStatus;
  }

  @override
  set selectedStatus(String? value) {
    _$selectedStatusAtom.reportWrite(value, super.selectedStatus, () {
      super.selectedStatus = value;
    });
  }

  late final _$listAllMeAsyncAction = AsyncAction(
    'ReservaCarroControllerBase.listAllMe',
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

  late final _$changePageAsyncAction = AsyncAction(
    'ReservaCarroControllerBase.changePage',
    context: context,
  );

  @override
  Future<void> changePage(int page) {
    return _$changePageAsyncAction.run(() => super.changePage(page));
  }

  late final _$changeStatusReservaAsyncAction = AsyncAction(
    'ReservaCarroControllerBase.changeStatusReserva',
    context: context,
  );

  @override
  Future<void> changeStatusReserva(int page, String statusReserva) {
    return _$changeStatusReservaAsyncAction.run(
      () => super.changeStatusReserva(page, statusReserva),
    );
  }

  late final _$registerAsyncAction = AsyncAction(
    'ReservaCarroControllerBase.register',
    context: context,
  );

  @override
  Future<void> register(ReservaCarroRegister param) {
    return _$registerAsyncAction.run(() => super.register(param));
  }

  late final _$cancelAsyncAction = AsyncAction(
    'ReservaCarroControllerBase.cancel',
    context: context,
  );

  @override
  Future<void> cancel(int param) {
    return _$cancelAsyncAction.run(() => super.cancel(param));
  }

  late final _$detailAsyncAction = AsyncAction(
    'ReservaCarroControllerBase.detail',
    context: context,
  );

  @override
  Future<void> detail(int param) {
    return _$detailAsyncAction.run(() => super.detail(param));
  }

  late final _$updateProofAsyncAction = AsyncAction(
    'ReservaCarroControllerBase.updateProof',
    context: context,
  );

  @override
  Future<void> updateProof(ReservaCarroUpdateProof param) {
    return _$updateProofAsyncAction.run(() => super.updateProof(param));
  }

  late final _$updateReturnDateAsyncAction = AsyncAction(
    'ReservaCarroControllerBase.updateReturnDate',
    context: context,
  );

  @override
  Future<void> updateReturnDate(ReservaCarroUpdateReturnData param) {
    return _$updateReturnDateAsyncAction.run(
      () => super.updateReturnDate(param),
    );
  }

  late final _$cleanReserveAsyncAction = AsyncAction(
    'ReservaCarroControllerBase.cleanReserve',
    context: context,
  );

  @override
  Future<void> cleanReserve() {
    return _$cleanReserveAsyncAction.run(() => super.cleanReserve());
  }

  @override
  String toString() {
    return '''
selectedStatus: ${selectedStatus},
isLoading: ${isLoading},
isServerError: ${isServerError},
reservas: ${reservas},
reserva: ${reserva},
currentPage: ${currentPage},
totalPages: ${totalPages}
    ''';
  }
}
