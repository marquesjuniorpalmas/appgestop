// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class SituacaoContratoEntity extends Equatable{
  final int id;
  final String nome;
  const SituacaoContratoEntity({
    required this.id,
    required this.nome,
  });

  @override
  List<Object?> get props => [id, nome];
}
