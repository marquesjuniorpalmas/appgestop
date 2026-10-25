// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class TipoPessoaEntity extends Equatable {
  final int id;
  final String nome;
  const TipoPessoaEntity({required this.id, required this.nome});

  @override
  List<Object?> get props => [id, nome];
}
