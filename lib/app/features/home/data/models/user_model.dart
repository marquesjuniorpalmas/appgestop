import 'package:gestop/app/features/home/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.createdAt,
    super.playerId,
    required super.reservaAtiva,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      createdAt: json['created_at'] as String,
      playerId: json['player_id'] as String?,
      reservaAtiva: json['reserva_ativa'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'email': email,
      'created_at': createdAt,
      'player_id': playerId,
      'reserva_ativa': reservaAtiva,
    };
  }
}
