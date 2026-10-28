import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/carro_categoria_model.dart';
import 'package:gestop/app/features/home/data/models/carro_imagem_model.dart';
import 'package:gestop/app/features/home/data/models/carro_model.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';

void main() {
  group('CarroModel', () {
    final tCarroModelJson = {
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
      'valor_caucao': 150.0, 
      'categorias': [
        {'id': 1, 'nome': 'SUV'}
      ],
      'imagens': [
        {'id': 1, 'imagem': 'foto.jpg'}
      ],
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
      valorCaucao: 150.0,
      categorias: [CarroCategoriaModel(id: 1, nome: 'SUV')],
      imagens: [CarroImagemModel(id: 1, imagem: 'foto.jpg')],
    );

    test('deve ser uma subclasse de CarroEntity', () {
      expect(tCarroModel, isA<CarroEntity>());
    });

    group('fromJson', () {
      test(
        'deve retornar um CarroModel válido quando o JSON estiver totalmente correto',
        () {
          final result = CarroModel.fromJson(tCarroModelJson);

          expect(result, isA<CarroModel>());
          expect(result.id, 1);
          expect(result.marca, 'Toyota');
          expect(result.categorias, isA<List<CarroCategoriaModel>>());
          expect(result.categorias.first.nome, 'SUV');
          expect(result.imagens, isA<List<CarroImagemModel>>());
          expect(result.imagens.first.imagem, 'foto.jpg');
        },
      );

      test(
        'deve retornar listas vazias quando categorias e imagens forem nulas no JSON',
        () {
          final Map<String, dynamic> minimalJson = {
            'id': 1,
            'categorias': null,
            'imagens': null,
          };

          final result = CarroModel.fromJson(minimalJson);

          expect(result.categorias, isEmpty);
          expect(result.imagens, isEmpty);
        },
      );

      test(
        'deve lançar TypeError quando o campo obrigatório "id" for nulo',
        () {
          final Map<String, dynamic> invalidJson = {
            'id': null,
            'categorias': [],
            'imagens': [],
          };

          expect(
            () => CarroModel.fromJson(invalidJson),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando o tipo de "id" estiver incorreto',
        () {
          final Map<String, dynamic> wrongTypeJson = {
            'id': '1', 
            'categorias': [],
            'imagens': [],
          };

          expect(
            () => CarroModel.fromJson(wrongTypeJson),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test('deve retornar um Map<String, dynamic> com os dados corretos', () {
        final result = tCarroModel.toJson();

        expect(result, isA<Map<String, dynamic>>());
        expect(result['id'], 1);
        expect(result['marca'], 'Toyota');
        expect(result['entrega_imediata'], true);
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
        expect(result['valor_aluguer'], isA<double>());
      });
    });
  });
}