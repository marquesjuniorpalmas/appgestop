import 'package:gestop/app/features/home/domain/params/conta/conta_read_ia_param.dart';

class ContaModel extends ContaReadIaParam {
  const ContaModel({
    super.invoiceDate,
    super.invoiceNumber,
    super.totalValue,
    super.vatAmount,
    super.vatRate,
    super.issuerTaxId,
    super.customerTaxId,
    super.tipo,
    super.qrcode,
    super.camposNaoLidos
  });
  factory ContaModel.fromJson(Map<String, dynamic> json) {
    return ContaModel(
      issuerTaxId: json['issuer_tax_id'] as String?,
      customerTaxId: json['customer_tax_id'] as String?,
      invoiceDate: json['invoice_date'] as String?,
      invoiceNumber: json['invoice_number'] as String?,
      totalValue: json['total_value'] as String?,
      vatAmount: json['vat_amount'] as String?,
      vatRate: json['vat_rate'] as String?,
      tipo: json['tipo'] as String?,
      qrcode: json['qrcode'] as String?,
      camposNaoLidos: json['campos_nao_lidos'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'issuer_tax_id': issuerTaxId,
      'customer_tax_id': customerTaxId,
      'invoice_date': invoiceDate,
      'invoice_number': invoiceNumber,
      'total_value': totalValue,
      'vat_amount': vatAmount,
      'vat_rate': vatRate,
      'tipo': tipo,
      'qrcode': qrcode,
      'campos_nao_lidos': camposNaoLidos,
    };
  }
}
