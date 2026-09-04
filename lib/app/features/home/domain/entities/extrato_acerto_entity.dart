// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class ExtratoAcertoEntity extends Equatable {
  final int id;
  final String dataacerto;
  final int codigo;
  final String situacao;
  final int situacaoId;
  const ExtratoAcertoEntity({
    required this.id,
    required this.dataacerto,
    required this.codigo,
    required this.situacao,
    required this.situacaoId,
  });

  @override
  List<Object?> get props => [id, dataacerto, codigo, situacao, situacaoId];
}
