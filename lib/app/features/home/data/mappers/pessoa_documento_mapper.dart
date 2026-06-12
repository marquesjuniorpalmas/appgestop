import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';

extension PessoaDocumentoRegisterMapper on PessoaDocumentoRegisterParam {
  Map<String, dynamic> toMap() => {
    'tipo_documento': tipoDocumento,
    'observacao': observacao,
    'documento': documento,
  };
}
