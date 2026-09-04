import 'package:gestop/app/features/auth/domain/entites/sistem_unit_entity.dart';

class SystemUnitModel extends SystemUnitEntity {
  const SystemUnitModel({required super.id, required super.name});

  factory SystemUnitModel.fromJson(Map<String, dynamic> json) {
    return SystemUnitModel(id: json['id'] as int, name: json['name'] as String);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'name': name};
  }
}
