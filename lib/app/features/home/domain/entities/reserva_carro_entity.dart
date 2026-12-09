// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';

class ReservaCarroEntity extends Equatable {
  final int id;
  final int pessoaId;
  final int carroId;
  final String? dataDevolucao;
  final String? motivoReprovacaoDataDevolucao;
  final String dataDevolucaoAceita;
  final String tipoReserva;
  final String? comprovanteTransferencia;
  final String dataCriacao;
  final String dataAtualizacao;
  final String? dataRetirada;
  final String statusReserva;
  final CarroEntity carro;
  const ReservaCarroEntity({
    required this.id,
    required this.pessoaId,
    required this.carroId,
    this.dataDevolucao,
    this.motivoReprovacaoDataDevolucao,
    required this.dataDevolucaoAceita,
    required this.tipoReserva,
    this.comprovanteTransferencia,
    required this.dataCriacao,
    required this.dataAtualizacao,
    this.dataRetirada,
    required this.statusReserva,
    required this.carro,
  });

  @override
  List<Object?> get props {
    return [
      id,
      pessoaId,
      carroId,
      dataDevolucao,
      motivoReprovacaoDataDevolucao,
      dataDevolucaoAceita,
      tipoReserva,
      comprovanteTransferencia,
      dataCriacao,
      dataAtualizacao,
      carro,
      statusReserva,
      dataRetirada,
    ];
  }
}
