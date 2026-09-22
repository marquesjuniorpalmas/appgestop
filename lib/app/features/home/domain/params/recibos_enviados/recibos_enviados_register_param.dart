// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:equatable/equatable.dart';

class RecibosEnviadosRegisterParam extends Equatable {
  final File documento;
  final double? valor;
  final String? descricao;
  final String? dateCreated;
  final double? iva;
  final String? tipo;
  final String? contribuinte;
  final String? qrcode;
  final String? camposFaltantes;

  const RecibosEnviadosRegisterParam( {
    required this.documento,
    this.valor,
    this.descricao,
    this.dateCreated,
    this.iva,
    this.tipo,
    this.contribuinte,
    this.qrcode,
    this.camposFaltantes,
  });

  @override
  List<Object?> get props => [
    documento,
    valor,
    descricao,
    dateCreated,
    iva,
    tipo,
    contribuinte,
    qrcode,
    camposFaltantes,
  ];
}
