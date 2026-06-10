import 'package:gestop/app/features/home/domain/entities/user_entity.dart';
import 'package:intl/intl.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.createdAt,
    super.playerId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      createdAt: DateFormat(
        'dd/MM/yyyy HH:mm:ss',
      ).parse(json['created_at'] as String),
      playerId: json['player_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'email': email,
      'created_at': createdAt.toIso8601String(),
      'player_id': playerId,
    };
  }
}
