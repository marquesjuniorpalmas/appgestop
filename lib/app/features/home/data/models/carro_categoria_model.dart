import 'package:gestop/app/features/home/domain/entities/carro_categoria_entity.dart';

class CarroCategoriaModel extends CarroCategoriaEntity {
  const CarroCategoriaModel({required super.id, required super.nome});

  factory CarroCategoriaModel.fromJson(Map<String, dynamic> json) {
    return CarroCategoriaModel(
      id: json['id'] as int,
      nome: json['nome'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'nome': nome};
  }
}
