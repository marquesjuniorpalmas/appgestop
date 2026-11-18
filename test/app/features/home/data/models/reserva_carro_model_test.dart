import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/carro_model.dart';
import 'package:gestop/app/features/home/data/models/reserva_carro_model.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';

void main() {
  group('ReservaCarroModel', () {
    final tReservaCarroModelJson = {
      'id': 1,
      'pessoa_id': 10,
      'carro_id': 5,
      'data_devolucao_aceita': '2026-10-10',
      'tipo_reserva': 'Padrão',
      'comprovante_transferencia': 'comprovante.pdf',
      'data_criacao': '2026-10-01 10:00:00',
      'data_atualizacao': '2026-10-02 12:00:00',
      'data_devolucao': '2026-10-15',
      'motivo_reprovacao_data_devolucao': null,
      'carros': [
        {
          'id': 5,
          'data_cobranca_aluguer': '2026-10-01',
          'data_prevista_disponibilidade': '2026-10-05',
          'ano': 2024,
          'entrega_imediata': true,
          'marca': 'Toyota',
          'matricula': 'AA-00-AA',
          'modelo': 'Corolla',
          'status_reserva': 'Disponível',
          'tipo_caixa': 'Automática',
          'tipo_combustivel': 'Gasolina',
          'valor_aluguer': 150.0,
          'valor_caucao': 150.0,
          'categorias': [],
          'imagens': [],
        },
      ],
    };

    const tReservaCarroModel = ReservaCarroModel(
      id: 1,
      pessoaId: 10,
      carroId: 5,
      dataDevolucaoAceita: '2026-10-10',
      tipoReserva: 'Padrão',
      comprovanteTransferencia: 'comprovante.pdf',
      dataCriacao: '2026-10-01 10:00:00',
      dataAtualizacao: '2026-10-02 12:00:00',
      dataDevolucao: '2026-10-15',
      motivoReprovacaoDataDevolucao: null,
      carros: [
        CarroModel(
          id: 5,
          dataCobrancaAluguer: '2026-10-01',
          dataPrevistaDisponibilidade: '2026-10-05',
          ano: 2024,
          entregaImediata: true,
          marca: 'Toyota',
          matricula: 'AA-00-AA',
          modelo: 'Corolla',
          statusReserva: 'Disponível',
          tipoCaixa: 'Automática',
          tipoCombustivel: 'Gasolina',
          valorAluguer: 150.0,
          valorCaucao: 150.0,
          categorias: [],
          imagens: [],
        ),
      ],
    );

    test('deve ser uma subclasse de ReservaCarroEntity', () {
      expect(tReservaCarroModel, isA<ReservaCarroEntity>());
    });

    group('fromJson', () {
      test(
        'deve retornar um ReservaCarroModel válido quando o JSON estiver totalmente correto',
        () {
          final result = ReservaCarroModel.fromJson(tReservaCarroModelJson);

          expect(result, isA<ReservaCarroModel>());
          expect(result.id, 1);
          expect(result.pessoaId, 10);
          expect(result.carroId, 5);
          expect(result.dataDevolucao, '2026-10-15');
          expect(result.carros, isA<List<CarroModel>>());
          expect(result.carros.first.id, 5);
          expect(result.carros.first.marca, 'Toyota');
        },
      );

      test(
        'deve retornar lista vazia de carros quando o campo "carros" for nulo no JSON',
        () {
          final Map<String, dynamic> minimalJson = {
            'id': 1,
            'pessoa_id': 10,
            'carro_id': 5,
            'data_devolucao_aceita': '2026-10-10',
            'tipo_reserva': 'Padrão',
            'comprovante_transferencia': 'comprovante.pdf',
            'data_criacao': '2026-10-01 10:00:00',
            'data_atualizacao': '2026-10-02 12:00:00',
            'carros': null,
          };

          final result = ReservaCarroModel.fromJson(minimalJson);

          expect(result.carros, isEmpty);
        },
      );

      test(
        'deve lançar TypeError quando o campo obrigatório "id" for nulo',
        () {
          final Map<String, dynamic> invalidJson = {
            ...tReservaCarroModelJson,
            'id': null,
          };

          expect(
            () => ReservaCarroModel.fromJson(invalidJson),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando o tipo de "pessoa_id" estiver incorreto',
        () {
          final Map<String, dynamic> wrongTypeJson = {
            ...tReservaCarroModelJson,
            'pessoa_id': '10',
          };

          expect(
            () => ReservaCarroModel.fromJson(wrongTypeJson),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test('deve retornar um Map<String, dynamic> com os dados corretos', () {
        final result = tReservaCarroModel.toJson();

        expect(result, isA<Map<String, dynamic>>());
        expect(result['id'], 1);
        expect(result['pessoa_id'], 10);
        expect(result['carro_id'], 5);
        expect(result['tipo_reserva'], 'Padrão');
        expect(result['data_devolucao'], '2026-10-15');
      });

      test(
        'deve conter todas as chaves e tipos esperados no Map retornado',
        () {
          final result = tReservaCarroModel.toJson();

          expect(
            result.keys,
            containsAll([
              'id',
              'pessoa_id',
              'carro_id',
              'data_devolucao_aceita',
              'tipo_reserva',
              'comprovante_transferencia',
              'data_criacao',
              'data_atualizacao',
              'data_devolucao',
              'motivo_reprovacao_data_devolucao',
            ]),
          );
          expect(result['id'], isA<int>());
          expect(result['pessoa_id'], isA<int>());
          expect(result['carro_id'], isA<int>());
          expect(result['tipo_reserva'], isA<String>());
          expect(result['comprovante_transferencia'], isA<String>());
        },
      );
    });
  });
}
