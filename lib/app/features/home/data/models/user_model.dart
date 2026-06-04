import 'package:gestop/app/features/home/domain/entities/user_entity.dart';
import 'package:intl/intl.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.nome,
    required super.email,
    required super.dtCadastro,
    super.playerId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      nome: json['nome'] as String,
      email: json['email'] as String,
      dtCadastro: DateFormat(
        'dd/MM/yyyy HH:mm:ss',
      ).parse(json['dt_cadastro'] as String),
      playerId: json['player_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'email': email,
      'dt_cadastro': dtCadastro.toIso8601String(),
      'player_id': playerId,
    };
  }
}
