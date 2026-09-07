// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class PessoaEntity extends Equatable{
  final String? cartaoTvdeImagem;
  const PessoaEntity({
    this.cartaoTvdeImagem,
  });

  @override
  List<Object?> get props => [cartaoTvdeImagem];
}
