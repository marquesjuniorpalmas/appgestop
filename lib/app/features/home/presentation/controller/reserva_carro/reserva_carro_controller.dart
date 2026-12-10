import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_register.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_proof.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_return_data.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/reserva_carro/reserva_carro_viewmodel.dart';
import 'package:mobx/mobx.dart';
part 'reserva_carro_controller.g.dart';

class ReservaCarroController = ReservaCarroControllerBase
    with _$ReservaCarroController;

abstract class ReservaCarroControllerBase with Store {
  final ReservaCarroViewmodel reservaCarroViewmodel;
  ReservaCarroControllerBase({required this.reservaCarroViewmodel});

  @observable
  String? selectedStatus;

  @computed
  bool get isLoading => reservaCarroViewmodel.isLoading;

  @computed
  bool get isServerError => reservaCarroViewmodel.serverError;

  @computed
  List<ReservaCarroEntity>? get reservas => reservaCarroViewmodel.reservas;

  @computed
  ReservaCarroEntity? get reserva => reservaCarroViewmodel.reserva;

  @computed
  int get currentPage => reservaCarroViewmodel.currentPage;

  @computed
  int get totalPages => reservaCarroViewmodel.totalPages;

 @action
  Future<void> listAllMe({
    int page = 1,
    String? tipoReserva,
    String? statusReserva,
  }) async {
    await reservaCarroViewmodel.listAllMe(
      page: page,
      tipoReserva: tipoReserva,
      statusReserva: statusReserva,
    );
  }

  @action
  Future<void> changePage(int page) async {
    await listAllMe(page: page);
  }

  @action
  Future<void> changeStatusReserva(int page, String statusReserva) async {
    selectedStatus = statusReserva;
    await listAllMe(statusReserva: statusReserva, page: page);
  }

  @action
  Future<void> register(ReservaCarroRegister param) async {
    await reservaCarroViewmodel.register(param);
  }

  @action
  Future<void> cancel(int param) async {
    await reservaCarroViewmodel.cancel(param);
  }

  @action
  Future<void> detail(int param) async {
    await reservaCarroViewmodel.detail(param);
  }

  @action
  Future<void> updateProof(ReservaCarroUpdateProof param) async {
    await reservaCarroViewmodel.updateProof(param);
  }

  @action
  Future<void> updateReturnDate(ReservaCarroUpdateReturnData param) async {
    await reservaCarroViewmodel.updateReturnDate(param);
  }

  @action
  Future<void> cleanReserve() async {
    await reservaCarroViewmodel.cleanReserve();
  }
}
