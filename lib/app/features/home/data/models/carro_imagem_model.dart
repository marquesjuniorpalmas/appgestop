import 'package:gestop/app/features/home/domain/entities/carro_imagem_entity.dart';

class CarroImagemModel extends CarroImagemEntity {
  const CarroImagemModel({required super.id, required super.imagem});

  factory CarroImagemModel.fromJson(Map<String, dynamic> json) {
    return CarroImagemModel(
      id: json['id'] as int,
      imagem: json['imagem'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'imagem': imagem};
  }
}
