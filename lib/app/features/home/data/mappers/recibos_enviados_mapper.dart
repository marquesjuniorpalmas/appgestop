import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_register_param.dart';

extension RecibosEnviadosMapper on RecibosEnviadosRegisterParam {
  Map<String, dynamic> toMap() => {
    'documento': documento,
    'valor': valor,
    'descricao': descricao,
    'date_created': dateCreated,
    'iva': iva,
    'tipo': tipo,
    'contribuinte': contribuinte,
    'qrcode': qrcode,
    'campos_faltantes': camposFaltantes,
  };
}
