// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class TemplateContratoEntity extends Equatable {
  final int id;
  final String nome;
  final int codigo;
  const TemplateContratoEntity({
    required this.id,
    required this.nome,
    required this.codigo,
  });

  @override
  List<Object?> get props => [id, nome, codigo];
}
