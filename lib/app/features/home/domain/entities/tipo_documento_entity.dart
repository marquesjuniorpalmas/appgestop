// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class TipoDocumentoEntity extends Equatable {
  final int id;
  final String nome;
  final bool ativo;
  final bool enviado;
  final bool reenvio;
  const TipoDocumentoEntity({
    required this.id,
    required this.nome,
    required this.ativo,
    required this.enviado,
    required this.reenvio,
  });

  @override
  List<Object?> get props => [id, nome, ativo, enviado, reenvio];
}
