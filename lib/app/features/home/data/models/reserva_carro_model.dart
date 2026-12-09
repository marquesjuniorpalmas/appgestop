import 'package:gestop/app/features/home/data/models/carro_model.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';

class ReservaCarroModel extends ReservaCarroEntity {
  const ReservaCarroModel({
    required super.id,
    required super.pessoaId,
    required super.carroId,
    super.dataDevolucao,
    super.motivoReprovacaoDataDevolucao,
    required super.dataDevolucaoAceita,
    required super.tipoReserva,
    super.comprovanteTransferencia,
    required super.dataCriacao,
    required super.dataAtualizacao,
    required super.statusReserva,
    required super.carro, 
    super.dataRetirada,
  });

  factory ReservaCarroModel.fromJson(Map<String, dynamic> json) {
    return ReservaCarroModel(
      id: json['id'] as int,
      pessoaId: json['pessoa_id'] as int,
      carroId: json['carro_id'] as int,
      dataDevolucaoAceita: json['data_devolucao_aceita'] as String,
      tipoReserva: json['tipo_reserva'] as String,
      comprovanteTransferencia: json['comprovante_transferencia'] as String?,
      dataCriacao: json['data_criacao'] as String,
      dataAtualizacao: json['data_atualizacao'] as String,
      carro: CarroModel.fromJson(json['carro'] as Map<String, dynamic>),
      dataDevolucao: json['data_devolucao'] as String?,
      motivoReprovacaoDataDevolucao: json['motivo_reprovacao_data_devolucao'] as String?,
      statusReserva: json['status_reserva'] as String,
      dataRetirada: json['data_retirada'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'pessoa_id': pessoaId,
      'carro_id': carroId,
      'data_devolucao_aceita': dataDevolucaoAceita,
      'tipo_reserva': tipoReserva,
      'comprovante_transferencia': comprovanteTransferencia,
      'data_criacao': dataCriacao,
      'data_atualizacao': dataAtualizacao,
      'data_devolucao': dataDevolucao,
      'status_reserva': statusReserva,
      'motivo_reprovacao_data_devolucao': motivoReprovacaoDataDevolucao,
      'data_retirada': dataRetirada,
      'carro': (carro as CarroModel).toJson(),
    };
  }
}