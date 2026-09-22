// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class ContaReadIaParam extends Equatable {
  final String? invoiceDate;
  final String? invoiceNumber;
  final String? totalValue;
  final String? vatAmount;
  final String? vatRate;
  final String? issuerTaxId;
  final String? customerTaxId;
  final String? tipo;
  final String? qrcode;
  final String? camposNaoLidos;

  const ContaReadIaParam({
    this.invoiceDate,
    this.invoiceNumber,
    this.totalValue,
    this.vatAmount,
    this.vatRate,
    this.issuerTaxId,
    this.customerTaxId,
    this.tipo,
    this.qrcode,
    this.camposNaoLidos
  });

  @override
  List<Object?> get props => [
    invoiceDate,
    invoiceNumber,
    totalValue,
    vatAmount,
    vatRate,
    issuerTaxId,
    customerTaxId,
    tipo,
    qrcode,
    camposNaoLidos
  ];
}
