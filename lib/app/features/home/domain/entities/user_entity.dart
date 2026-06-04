// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String nome;
  final String email;
  final String? playerId;
  final DateTime dtCadastro;
  const UserEntity({
    required this.id,
    required this.nome,
    required this.email,
    this.playerId,
    required this.dtCadastro,
  });
  
  @override
  List<Object?> get props => [id, nome, email, playerId, dtCadastro];
}
