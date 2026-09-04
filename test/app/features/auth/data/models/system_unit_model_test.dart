import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/auth/data/models/system_unit_model.dart';

void main() {
  group('SystemUnitModel', () {
    group('fromJson', () {
      test(
        'deve criar SystemUnitModel corretamente quando json for válido',
        () {
          final json = {'id': 1, 'name': 'Unidade Central'};

          final result = SystemUnitModel.fromJson(json);

          expect(result.id, 1);
          expect(result.name, 'Unidade Central');
        },
      );

      test('deve lançar TypeError quando id for String', () {
        final json = {'id': '1', 'name': 'Unidade Central'};

        expect(() => SystemUnitModel.fromJson(json), throwsA(isA<TypeError>()));
      });

      test('deve lançar TypeError quando id for nulo', () {
        final json = {'id': null, 'name': 'Unidade Central'};

        expect(() => SystemUnitModel.fromJson(json), throwsA(isA<TypeError>()));
      });

      test('deve lançar TypeError quando name for inválido', () {
        final json = {'id': 1, 'name': 123};

        expect(() => SystemUnitModel.fromJson(json), throwsA(isA<TypeError>()));
      });

      test('deve lançar TypeError quando name for nulo', () {
        final json = {'id': 1, 'name': null};

        expect(() => SystemUnitModel.fromJson(json), throwsA(isA<TypeError>()));
      });
    });

    group('toJson', () {
      test('deve converter SystemUnitModel para Map<String, dynamic>', () {
        const model = SystemUnitModel(id: 1, name: 'Unidade Central');

        final result = model.toJson();

        expect(result, {'id': 1, 'name': 'Unidade Central'});
      });
    });
  });
}
