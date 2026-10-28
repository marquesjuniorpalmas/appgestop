import 'package:gestop/app/features/home/domain/entities/carro_carta_verde_entity.dart';

class CarroCartaVerdeModel extends CarroCartaVerdeEntity {
  const CarroCartaVerdeModel({super.cartaVerde});

  factory CarroCartaVerdeModel.fromJson(Map<String, dynamic> json) {
    return CarroCartaVerdeModel(cartaVerde: json['carta_verde'] as String?);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'carta_verde': cartaVerde};
  }
}
