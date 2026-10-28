// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class CarroCategoriaEntity extends Equatable {
  final int id;
  final String nome;
  const CarroCategoriaEntity({
    required this.id,
    required this.nome,
  });

  @override
  List<Object> get props => [id, nome];
}
