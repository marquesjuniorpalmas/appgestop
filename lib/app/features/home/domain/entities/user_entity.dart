// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final int id;
  final String name;
  final String email;
  final String? playerId;
  final String createdAt;
  final bool reservaAtiva;
  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.playerId,
    required this.createdAt,
    required this.reservaAtiva,
  });

  @override
  List<Object?> get props => [id, name, email, playerId, createdAt, reservaAtiva];
}
