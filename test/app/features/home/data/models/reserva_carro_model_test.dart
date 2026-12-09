import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/carro_categoria_model.dart';
import 'package:gestop/app/features/home/data/models/carro_imagem_model.dart';
import 'package:gestop/app/features/home/data/models/carro_model.dart';
import 'package:gestop/app/features/home/data/models/reserva_carro_model.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';

void main() {
  group('ReservaCarroModel', () {
    const tCategoriaJson = <String, dynamic>{'id': 1, 'nome': 'SUV'};
    const tImagemJson = <String, dynamic>{'id': 1, 'imagem': 'foto.jpg'};

    final tCarroJson = <String, dynamic>{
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
      'reservou_carro': false,
      'tem_carro_reservado': false,
      'status': 'ativo',
      'categorias': [tCategoriaJson],
      'imagens': [tImagemJson],
    };

    const tCarroModel = CarroModel(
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
      reservouCarro: false,
      temCarroReservado: false,
      status: 'ativo',
      categorias: [CarroCategoriaModel(id: 1, nome: 'SUV')],
      imagens: [CarroImagemModel(id: 1, imagem: 'foto.jpg')],
    );

    final tReservaCarroModelJson = <String, dynamic>{
      'id': 1,
      'pessoa_id': 10,
      'carro_id': 5,
      'data_devolucao_aceita': '2026-10-10',
      'tipo_reserva': 'Padrão',
      'comprovante_transferencia': 'comprovante.pdf',
      'data_criacao': '2026-10-01 10:00:00',
      'data_atualizacao': '2026-10-02 12:00:00',
      'data_devolucao': '2026-10-15',
      'data_retirada': '2026-10-03 09:00:00',
      'motivo_reprovacao_data_devolucao': null,
      'status_reserva': 'Confirmada',
      'carro': tCarroJson,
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
      dataRetirada: '2026-10-03 09:00:00',
      motivoReprovacaoDataDevolucao: null,
      statusReserva: 'Confirmada',
      carro: tCarroModel,
    );

    test('deve ser uma subclasse de ReservaCarroEntity', () {
      expect(tReservaCarroModel, isA<ReservaCarroEntity>());
    });

    group('fromJson', () {
      test(
        'deve retornar um ReservaCarroModel válido com carro, categorias e imagens preenchidos',
        () {
          final result = ReservaCarroModel.fromJson(tReservaCarroModelJson);

          expect(result, isA<ReservaCarroModel>());
          expect(result.id, 1);
          expect(result.pessoaId, 10);
          expect(result.carroId, 5);
          expect(result.statusReserva, 'Confirmada');
          expect(result.dataDevolucao, '2026-10-15');
          expect(result.dataRetirada, '2026-10-03 09:00:00');

          expect(result.carro, isA<CarroModel>());
          expect(result.carro.id, 5);
          expect(result.carro.marca, 'Toyota');
          expect(result.carro.categorias, hasLength(1));
          expect(result.carro.categorias.first, isA<CarroCategoriaModel>());
          expect(result.carro.categorias.first.nome, 'SUV');
          expect(result.carro.imagens, hasLength(1));
          expect(result.carro.imagens.first, isA<CarroImagemModel>());
          expect(result.carro.imagens.first.imagem, 'foto.jpg');
        },
      );

      test(
        'deve aceitar campos opcionais nulos e listas vazias dentro de carro',
        () {
          final minimalJson = <String, dynamic>{
            'id': 1,
            'pessoa_id': 10,
            'carro_id': 5,
            'data_devolucao_aceita': '2026-10-10',
            'tipo_reserva': 'Padrão',
            'comprovante_transferencia': null,
            'data_criacao': '2026-10-01 10:00:00',
            'data_atualizacao': '2026-10-02 12:00:00',
            'data_devolucao': null,
            'data_retirada': null,
            'motivo_reprovacao_data_devolucao': null,
            'status_reserva': 'Pendente',
            'carro': {
              ...tCarroJson,
              'categorias': null,
              'imagens': null,
            },
          };

          final result = ReservaCarroModel.fromJson(minimalJson);

          expect(result.comprovanteTransferencia, isNull);
          expect(result.dataDevolucao, isNull);
          expect(result.dataRetirada, isNull);
          expect(result.motivoReprovacaoDataDevolucao, isNull);
          expect(result.carro.categorias, isEmpty);
          expect(result.carro.imagens, isEmpty);
        },
      );

      test(
        'deve lançar TypeError quando o campo obrigatório "id" for nulo',
        () {
          final invalidJson = <String, dynamic>{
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
          final wrongTypeJson = <String, dynamic>{
            ...tReservaCarroModelJson,
            'pessoa_id': '10',
          };

          expect(
            () => ReservaCarroModel.fromJson(wrongTypeJson),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando "status_reserva" for nulo',
        () {
          final missingStatusJson = <String, dynamic>{
            ...tReservaCarroModelJson,
            'status_reserva': null,
          };

          expect(
            () => ReservaCarroModel.fromJson(missingStatusJson),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando "carro" for nulo ou não for um Map',
        () {
          final missingCarroJson = <String, dynamic>{
            ...tReservaCarroModelJson,
            'carro': null,
          };

          final nonMapCarroJson = <String, dynamic>{
            ...tReservaCarroModelJson,
            'carro': 'invalido',
          };

          expect(
            () => ReservaCarroModel.fromJson(missingCarroJson),
            throwsA(isA<TypeError>()),
          );
          expect(
            () => ReservaCarroModel.fromJson(nonMapCarroJson),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando algum item aninhado de carro (categoria/imagem) vier inválido',
        () {
          final invalidNestedItemJson = <String, dynamic>{
            ...tReservaCarroModelJson,
            'carro': {
              ...tCarroJson,
              'categorias': [
                {'id': 1, 'nome': null},
              ],
            },
          };

          expect(
            () => ReservaCarroModel.fromJson(invalidNestedItemJson),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test('deve retornar um Map<String, dynamic> com os dados corretos', () {
        final result = tReservaCarroModel.toJson();

        expect(result['id'], 1);
        expect(result['pessoa_id'], 10);
        expect(result['carro_id'], 5);
        expect(result['tipo_reserva'], 'Padrão');
        expect(result['status_reserva'], 'Confirmada');
        expect(result['data_devolucao'], '2026-10-15');
        expect(result['data_retirada'], '2026-10-03 09:00:00');

        final carroMap = result['carro'] as Map<String, dynamic>;
        expect(carroMap['id'], 5);
        expect(carroMap['marca'], 'Toyota');
        expect(carroMap['status'], 'ativo');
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
              'data_retirada',
              'status_reserva',
              'motivo_reprovacao_data_devolucao',
              'carro',
            ]),
          );
          expect(result['id'], isA<int>());
          expect(result['pessoa_id'], isA<int>());
          expect(result['carro_id'], isA<int>());
          expect(result['tipo_reserva'], isA<String>());
          expect(result['status_reserva'], isA<String>());
          expect(result['comprovante_transferencia'], isA<String>());
          expect(result['data_retirada'], isA<String>());
        },
      );
    });
  });
}