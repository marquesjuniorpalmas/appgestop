// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class CategoriaTipoDocumentoEntity extends Equatable {
  final int id;
  final String nome;
  final bool ativo;
  const CategoriaTipoDocumentoEntity({
    required this.id,
    required this.nome,
    required this.ativo,
  });

  @override
  List<Object?> get props => [id, nome, ativo];
}
