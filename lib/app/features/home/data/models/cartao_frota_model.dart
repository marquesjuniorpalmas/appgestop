import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/cartao_frota_entity.dart';

class CartaoFrotaModel extends CartaoFrotaEntity {
  const CartaoFrotaModel({
    required super.id,
    super.administradora,
    super.cartao,
    super.frota,
    super.pin,
    super.situacao,
    super.validade,
  });

  factory CartaoFrotaModel.fromJson(Map<String, dynamic> json) {
    return CartaoFrotaModel(
      id: json['id'] as int,
      administradora:
          (json['administradora'] as String?) ?? TextConstant.unavailable,
      validade: (json['validade'] as String?) ?? TextConstant.unavailable,
      cartao: (json['cartao'] as String?) ?? TextConstant.unavailable,
      frota: (json['frota'] as String?) ?? TextConstant.unavailable,
      pin: (json['pin'] as String?) ?? TextConstant.unavailable,
      situacao: (json['situacao'] as String?) ?? TextConstant.unavailable,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'administradora': administradora,
      'validade': validade,
      'cartao': cartao,
      'frota': frota,
      'pin': pin,
      'situacao': situacao,
    };
  }
}
