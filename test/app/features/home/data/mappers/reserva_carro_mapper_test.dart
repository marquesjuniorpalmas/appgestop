import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/mappers/reserva_carro_mapper.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_register.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_proof.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_return_data.dart';

void main() {
  group('ReservaCarro Mappers & Params', () {
    group('ReservaCarroRegisterMapper', () {
      test('deve converter ReservaCarroRegister para Map corretamente', () {
        const param = ReservaCarroRegister(
          carroId: 5,
          tipoReserva: 'Padrão',
        );

        expect(param.toMap(), {
          'carro_id': 5,
          'tipo_reserva': 'Padrão',
        });
      });

      test('deve retornar Map<String, dynamic>', () {
        const param = ReservaCarroRegister(
          carroId: 1,
          tipoReserva: 'Especial',
        );

        final result = param.toMap();

        expect(result, isA<Map<String, dynamic>>());
        expect(result['carro_id'], isA<int>());
        expect(result['tipo_reserva'], isA<String>());
      });

      test('deve validar igualdade do Equatable em ReservaCarroRegister', () {
        const param1 = ReservaCarroRegister(carroId: 1, tipoReserva: 'Padrão');
        const param2 = ReservaCarroRegister(carroId: 1, tipoReserva: 'Padrão');
        const param3 = ReservaCarroRegister(carroId: 2, tipoReserva: 'Padrão');

        expect(param1, equals(param2));
        expect(param1, isNot(equals(param3)));
      });
    });

    group('ReservaCarroUpdateProofMapper', () {
      test('deve converter ReservaCarroUpdateProof para Map corretamente', () {
        final file = File('/tmp/comprovante.pdf');

        final param = ReservaCarroUpdateProof(
          id: 10,
          comprovante: file,
        );

        expect(param.toMap(), {
          'id': 10,
          'comprovante': file,
        });
      });

      test('deve retornar Map<String, dynamic>', () {
        final param = ReservaCarroUpdateProof(
          id: 5,
          comprovante: File('/tmp/teste.pdf'),
        );

        final result = param.toMap();

        expect(result, isA<Map<String, dynamic>>());
        expect(result['id'], isA<int>());
        expect(result['comprovante'], isA<File>());
      });

      test('deve manter a mesma instância do arquivo de comprovante', () {
        final file = File('/tmp/comprovante.pdf');

        final param = ReservaCarroUpdateProof(
          id: 1,
          comprovante: file,
        );

        final result = param.toMap();

        expect(identical(result['comprovante'], file), isTrue);
      });

      test('deve validar igualdade do Equatable em ReservaCarroUpdateProof', () {
        final file1 = File('/tmp/comprovante.pdf');

        final param1 = ReservaCarroUpdateProof(id: 1, comprovante: file1);
        final param2 = ReservaCarroUpdateProof(id: 1, comprovante: file1);

        expect(param1, equals(param2));
       
      });
    });

    group('ReservaCarroUpdateReturnDataMapper', () {
      test('deve converter ReservaCarroUpdateReturnData para Map corretamente', () {
        const param = ReservaCarroUpdateReturnData(
          id: 3,
          dataDevolucao: '2026-10-20',
        );

        expect(param.toMap(), {
          'id': 3,
          'data_devolucao': '2026-10-20',
        });
      });

      test('deve retornar Map<String, dynamic>', () {
        const param = ReservaCarroUpdateReturnData(
          id: 8,
          dataDevolucao: '2026-11-01',
        );

        final result = param.toMap();

        expect(result, isA<Map<String, dynamic>>());
        expect(result['id'], isA<int>());
        expect(result['data_devolucao'], isA<String>());
      });

      test('deve validar igualdade do Equatable em ReservaCarroUpdateReturnData', () {
        const param1 = ReservaCarroUpdateReturnData(id: 1, dataDevolucao: '2026-10-20');
        const param2 = ReservaCarroUpdateReturnData(id: 1, dataDevolucao: '2026-10-20');
        const param3 = ReservaCarroUpdateReturnData(id: 1, dataDevolucao: '2026-10-25');

        expect(param1, equals(param2));
        expect(param1, isNot(equals(param3)));
      });
    });
  });
}