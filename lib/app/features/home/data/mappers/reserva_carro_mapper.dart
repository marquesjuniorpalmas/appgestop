import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_register.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_proof.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_return_data.dart';

extension ReservaCarroRegisterMapper on ReservaCarroRegister {
  Map<String, dynamic> toMap() => {
    'carro_id': carroId,
    'tipo_reserva': tipoReserva,
  };
}

extension ReservaCarroUpdateProofMapper on ReservaCarroUpdateProof {
  Map<String, dynamic> toMap() => {
    'id': id,
    'comprovante': comprovante,
  };
}

extension ReservaCarroUpdateReturnDataMapper on ReservaCarroUpdateReturnData {
  Map<String, dynamic> toMap() => {
    'id': id,
    'data_devolucao': dataDevolucao,
  };
}