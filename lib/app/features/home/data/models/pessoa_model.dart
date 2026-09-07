import 'package:gestop/app/features/home/domain/entities/pessoa_entity.dart';

class PessoaModel extends PessoaEntity {
  const PessoaModel({super.cartaoTvdeImagem});

  factory PessoaModel.fromJson(Map<String, dynamic> json) {
    return PessoaModel(cartaoTvdeImagem: json['cartao_tvde_imagem'] as String?);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'cartao_tvde_imagem': cartaoTvdeImagem};
  }
}
