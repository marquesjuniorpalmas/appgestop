import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/carro_categoria_model.dart';
import 'package:gestop/app/features/home/data/models/carro_imagem_model.dart';
import 'package:gestop/app/features/home/data/models/carro_model.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';

void main() {
  group('CarroModel', () {
    const tCategoriaJson = <String, dynamic>{'id': 1, 'nome': 'SUV'};
    const tImagemJson = <String, dynamic>{'id': 1, 'imagem': 'foto.jpg'};

    const tCategoriaModel = CarroCategoriaModel(id: 1, nome: 'SUV');
    const tImagemModel = CarroImagemModel(id: 1, imagem: 'foto.jpg');

    final tCarroModelJson = <String, dynamic>{
      'id': 1,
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
      'valor_caucao': 300.0,
      'reservou_carro': false,
      'tem_carro_reservado': false,
      'status': 'ativo',
      'categorias': [tCategoriaJson],
      'imagens': [tImagemJson],
    };

    const tCarroModel = CarroModel(
      id: 1,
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
      valorCaucao: 300.0,
      reservouCarro: false,
      temCarroReservado: false,
      status: 'ativo',
      categorias: [tCategoriaModel],
      imagens: [tImagemModel],
    );

    test('deve ser uma subclasse de CarroEntity', () {
      expect(tCarroModel, isA<CarroEntity>());
    });

    group('fromJson', () {
      test(
        'deve retornar um CarroModel válido com categorias e imagens convertidas',
        () {
          final result = CarroModel.fromJson(tCarroModelJson);

          expect(result, isA<CarroModel>());
          expect(result.id, 1);
          expect(result.marca, 'Toyota');
          expect(result.valorAluguer, 150.0);
          expect(result.valorCaucao, 300.0);
          expect(result.reservouCarro, isFalse);
          expect(result.temCarroReservado, isFalse);
          expect(result.status, 'ativo');

          expect(result.categorias, hasLength(1));
          expect(result.categorias.first, isA<CarroCategoriaModel>());
          expect(result.categorias.first.id, 1);
          expect(result.categorias.first.nome, 'SUV');

          expect(result.imagens, hasLength(1));
          expect(result.imagens.first, isA<CarroImagemModel>());
          expect(result.imagens.first.id, 1);
          expect(result.imagens.first.imagem, 'foto.jpg');
        },
      );

      test(
        'deve converter valores numéricos e strings com vírgula para double em valorAluguer e valorCaucao',
        () {
          final jsonWithNumericStrings = <String, dynamic>{
            ...tCarroModelJson,
            'valor_aluguer': '125,50',
            'valor_caucao': 250,
          };

          final result = CarroModel.fromJson(jsonWithNumericStrings);

          expect(result.valorAluguer, 125.5);
          expect(result.valorCaucao, 250.0);
        },
      );

      test(
        'deve retornar null para valorAluguer e valorCaucao quando forem inválidos',
        () {
          final jsonWithInvalidDecimals = <String, dynamic>{
            ...tCarroModelJson,
            'valor_aluguer': 'abc',
            'valor_caucao': ['invalido'],
          };

          final result = CarroModel.fromJson(jsonWithInvalidDecimals);

          expect(result.valorAluguer, isNull);
          expect(result.valorCaucao, isNull);
        },
      );

      test(
        'deve retornar listas vazias quando categorias e imagens forem nulas no JSON',
        () {
          final minimalJson = <String, dynamic>{
            'id': 1,
            'reservou_carro': true,
            'tem_carro_reservado': false,
            'status': 'ativo',
            'categorias': null,
            'imagens': null,
          };

          final result = CarroModel.fromJson(minimalJson);

          expect(result.categorias, isEmpty);
          expect(result.imagens, isEmpty);
        },
      );

      test(
        'deve lançar TypeError quando um item de categorias tiver campo inválido',
        () {
          final invalidCategoriaJson = <String, dynamic>{
            ...tCarroModelJson,
            'categorias': [
              {'id': 1, 'nome': null},
            ],
          };

          expect(
            () => CarroModel.fromJson(invalidCategoriaJson),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando um item de imagens tiver campo inválido',
        () {
          final invalidImagemJson = <String, dynamic>{
            ...tCarroModelJson,
            'imagens': [
              {'id': '1', 'imagem': 'foto.jpg'},
            ],
          };

          expect(
            () => CarroModel.fromJson(invalidImagemJson),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando campos obrigatórios forem nulos ou de tipo inválido',
        () {
          for (final field in [
            'id',
            'reservou_carro',
            'tem_carro_reservado',
            'status',
          ]) {
            final nullFieldJson = <String, dynamic>{
              ...tCarroModelJson,
              field: null,
            };

            expect(
              () => CarroModel.fromJson(nullFieldJson),
              throwsA(isA<TypeError>()),
              reason: 'Falhou quando "$field" é null',
            );
          }

          final wrongIdJson = <String, dynamic>{
            ...tCarroModelJson,
            'id': '1',
          };
          expect(
            () => CarroModel.fromJson(wrongIdJson),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test('deve retornar um Map<String, dynamic> com os dados corretos', () {
        final result = tCarroModel.toJson();

        expect(result['id'], 1);
        expect(result['marca'], 'Toyota');
        expect(result['status'], 'ativo');
        expect(result['entrega_imediata'], true);
        expect(result['valor_aluguer'], 150.0);
        expect(result['valor_caucao'], 300.0);
      });

      test('deve conter todas as chaves e tipos esperados no Map retornado', () {
        final result = tCarroModel.toJson();

        expect(
          result.keys,
          containsAll([
            'id',
            'data_cobranca_aluguer',
            'data_prevista_disponibilidade',
            'ano',
            'entrega_imediata',
            'marca',
            'matricula',
            'modelo',
            'status',
            'status_reserva',
            'tipo_caixa',
            'tipo_combustivel',
            'valor_aluguer',
            'valor_caucao',
          ]),
        );
        expect(result['id'], isA<int>());
        expect(result['ano'], isA<int>());
        expect(result['entrega_imediata'], isA<bool>());
        expect(result['marca'], isA<String>());
        expect(result['status'], isA<String>());
        expect(result['valor_aluguer'], isA<double>());
        expect(result['valor_caucao'], isA<double>());
      });
    });
  });
}