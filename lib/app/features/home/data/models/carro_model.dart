import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';

class CarroModel extends CarroEntity {
  const CarroModel({super.cartaVerde});

  factory CarroModel.fromJson(Map<String, dynamic> json) {
    return CarroModel(cartaVerde: json['carta_verde'] as String?);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'carta_verde': cartaVerde};
  }
}
