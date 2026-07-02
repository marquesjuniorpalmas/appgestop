// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class PessoaDocumentoEntity extends Equatable {
  final int id;
  final int pessoaId;
  final String caminho;
  final String? observacao;
  const PessoaDocumentoEntity({
    required this.id,
    required this.pessoaId,
    required this.caminho,
    this.observacao,
  });

  @override
  List<Object?> get props => [
    id,
    pessoaId,
    caminho,
    observacao,
  ];
}
