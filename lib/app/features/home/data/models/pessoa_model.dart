import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_entity.dart';

class PessoaModel extends PessoaEntity {
  const PessoaModel({
    super.cartaoTvdeImagem,
    super.id,
    super.nome,
    super.sobrenome,
    super.email,
    super.telemovel,
    super.gestor,
    super.gestorFrota,
    super.porcentagem,
    super.splitFavorecido,
    super.splitPagamento,
    super.splitTipo,
    super.splitValor,
  });

  factory PessoaModel.fromJson(Map<String, dynamic> json) {
    return PessoaModel(
      id: json['id'] as int?,
      nome: json['nome'] as String?,
      sobrenome: json['sobrenome'] as String?,
      telemovel: json['telemovel'] as String?,
      email: json['email'] as String?,
      cartaoTvdeImagem: json['cartao_tvde_imagem'] as String?,
      gestor: (json['gestor'] as String?) ?? TextConstant.unavailable,
      gestorFrota: (json['gestor_frota'] as String?) ?? TextConstant.unavailable,
      porcentagem: (json['porcentagem'] as String?) ?? TextConstant.unavailable,
      splitFavorecido:
          (json['split_favorecido'] as String?) ?? TextConstant.unavailable,
      splitPagamento:
          (json['split_pagamento'] as String?) ?? TextConstant.unavailable,
      splitTipo: (json['split_tipo'] as String?) ?? TextConstant.unavailable,
      splitValor: (json['split_valor'] as String?) ?? TextConstant.unavailable,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'sobrenome': sobrenome,
      'telemovel': telemovel,
      'email': email,
      'cartao_tvde_imagem': cartaoTvdeImagem,
      'gestor': gestor,
      'gestor_frota': gestorFrota,
      'porcentagem': porcentagem,
      'split_favorecido': splitFavorecido,
      'split_pagamento': splitPagamento,
      'split_tipo': splitTipo,
      'split_valor': splitValor,
    };
  }
}
