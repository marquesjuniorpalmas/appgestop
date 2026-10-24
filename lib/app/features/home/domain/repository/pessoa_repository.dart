import 'package:gestop/app/features/home/domain/entities/pessoa_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class PessoaRepository {
  AsyncResult<PessoaEntity> showTvdeCard();
  AsyncResult<PessoaEntity> showGeneralInformation();
  AsyncResult<PessoaEntity> showGestaoFrota();
  AsyncResult<Unit> updatePersonType(int param);
}
