import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/mappers/recibos_enviados_mapper.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_register_param.dart';
import 'package:mocktail/mocktail.dart';

class FileMock extends Mock implements File {}

void main() {
  late FileMock fileMock;

  setUp(() {
    fileMock = FileMock();
  });

  group('RecibosEnviadosMapper', () {
    test(
      'deve converter RecibosEnviadosRegisterParam em Map<String, dynamic> com sucesso com todos os campos preenchidos',
      () {
        final param = RecibosEnviadosRegisterParam(
          documento: fileMock,
          valor: 150.75,
          descricao: 'Pagamento de prestação de serviços',
          dateCreated: '2026-09-04',
          iva: 23.0,
          tipo: 'Fatura',
          contribuinte: '123456789',
          qrcode: 'https://exemplo.com/qrcode/123456',
          camposFaltantes: 'nenhum',
        );

        final resultMap = param.toMap();

        expect(resultMap, isA<Map<String, dynamic>>());
        expect(resultMap, {
          'documento': fileMock,
          'valor': 150.75,
          'descricao': 'Pagamento de prestação de serviços',
          'date_created': '2026-09-04',
          'iva': 23.0,
          'tipo': 'Fatura',
          'contribuinte': '123456789',
          'qrcode': 'https://exemplo.com/qrcode/123456',
          'campos_faltantes': 'nenhum',
        });
      },
    );

    test(
      'deve manter qrcode e campos_faltantes como null no Map quando os campos opcionais não forem informados',
      () {
        final param = RecibosEnviadosRegisterParam(
          documento: fileMock,
          valor: 100.0,
          descricao: 'Teste',
          dateCreated: '2026-09-04',
          iva: 0.0,
          tipo: 'Recibo',
          contribuinte: '987654321',
          qrcode: null,
          camposFaltantes: null,
        );

        final resultMap = param.toMap();

        expect(resultMap['qrcode'], isNull);
        expect(resultMap['campos_faltantes'], isNull);
        expect(resultMap['documento'], equals(fileMock));
      },
    );

    test(
      'deve conter todas as chaves esperadas no payload JSON da requisição',
      () {
        final param = RecibosEnviadosRegisterParam(
          documento: fileMock,
          valor: 100.0,
          descricao: 'Teste',
          dateCreated: '2026-09-04',
          iva: 0.0,
          tipo: 'Recibo',
          contribuinte: '987654321',
          qrcode: 'qrcode_string',
          camposFaltantes: 'nenhum',
        );

        final resultMap = param.toMap();

        expect(
          resultMap.keys,
          containsAll([
            'documento',
            'valor',
            'descricao',
            'date_created',
            'iva',
            'tipo',
            'contribuinte',
            'qrcode',
            'campos_faltantes',
          ]),
        );
      },
    );
  });
}