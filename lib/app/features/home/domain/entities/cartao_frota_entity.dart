// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class CartaoFrotaEntity extends Equatable {
  final int id;
  final String? administradora;
  final String? cartao;
  final String? validade;
  final String? pin;
  final String? frota;
  final String? situacao;
  const CartaoFrotaEntity({
    required this.id,
    this.administradora,
    this.cartao,
    this.validade,
    this.pin,
    this.frota,
    this.situacao,
  });

  @override
  List<Object?> get props => [id, administradora, cartao, validade, pin, frota, situacao];
}
