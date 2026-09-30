import 'package:gestop/app/features/home/data/models/paginacao_model.dart';
import 'package:gestop/app/features/home/data/models/pessoa_documento_model.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_geral_entity.dart';

class PessoaDocumentoGeralModel extends PessoaDocumentoGeralEntity {
  const PessoaDocumentoGeralModel({super.pagination, required super.data});

  factory PessoaDocumentoGeralModel.fromJson(Map<String, dynamic> json) {
    return PessoaDocumentoGeralModel(
      pagination: json['pagination'] != null
          ? PaginacaoModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
      data: json['data'] != null
          ? (json['data'] as List)
                .map(
                  (e) =>
                      PessoaDocumentoModel.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : [],
    );
  }
}
