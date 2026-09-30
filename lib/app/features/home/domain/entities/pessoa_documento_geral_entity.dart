
import 'package:equatable/equatable.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';

class PessoaDocumentoGeralEntity extends Equatable{
  final PaginacaoEntity? pagination;
  final List<PessoaDocumentoEntity> data;

  const PessoaDocumentoGeralEntity({
    required this.pagination,
    required this.data,
  });

  @override
  List<Object?> get props => [pagination, data];
}