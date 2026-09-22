// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class PessoaEntity extends Equatable {
  final int? id;
  final String? nome;
  final String? sobrenome;
  final String? email;
  final String? telemovel;
  final String? cartaoTvdeImagem;
  final String? gestorFrota;
  final String? porcentagem;
  final String? gestor;
  final String? splitPagamento;
  final String? splitTipo;
  final String? splitValor;
  final String? splitFavorecido;

  const PessoaEntity({
    this.id,
    this.nome,
    this.sobrenome,
    this.email,
    this.telemovel,
    this.cartaoTvdeImagem,
    this.gestorFrota,
    this.porcentagem,
    this.gestor,
    this.splitPagamento,
    this.splitTipo,
    this.splitValor,
    this.splitFavorecido,
  });

  @override
  List<Object?> get props => [
    id,
    nome,
    sobrenome,
    email,
    telemovel,
    cartaoTvdeImagem,
     gestorFrota,
    porcentagem,
    gestor,
    splitFavorecido,
    splitPagamento,
    splitValor,
    splitTipo,
  ];
}
