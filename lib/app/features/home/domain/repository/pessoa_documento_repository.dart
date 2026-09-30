import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_geral_entity.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class PessoaDocumentoRepository {
  AsyncResult<Unit> registerMe(PessoaDocumentoRegisterParam param);
  AsyncResult<PessoaDocumentoGeralEntity> listMe({int page = 1});
  AsyncResult<List<PessoaDocumentoEntity>> listMeActived();
}
