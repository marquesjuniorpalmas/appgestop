import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/user_model.dart';
import 'package:intl/intl.dart';

void main() {
  group('UserModel', () {
    group('fromJson', () {
      test(
        'deve criar UserModel corretamente quando json for válido',
        () {
          final json = {
            'id': '1',
            'nome': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'dt_cadastro': '04/06/2026 12:00:00',
            'player_id': 'player-123',
          };

          final result = UserModel.fromJson(json);

          expect(result.id, '1');
          expect(result.nome, 'Lázaro Alexandre');
          expect(result.email, 'test@email.com');
          expect(result.playerId, 'player-123');

          expect(
            result.dtCadastro,
            DateFormat(
              'dd/MM/yyyy HH:mm:ss',
            ).parse('04/06/2026 12:00:00'),
          );
        },
      );

      test(
        'deve criar UserModel com playerId nulo quando player_id não existir',
        () {
          final json = {
            'id': '1',
            'nome': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'dt_cadastro': '04/06/2026 12:00:00',
          };

          final result = UserModel.fromJson(json);

          expect(result.id, '1');
          expect(result.nome, 'Lázaro Alexandre');
          expect(result.email, 'test@email.com');
          expect(result.playerId, isNull);

          expect(
            result.dtCadastro,
            DateFormat(
              'dd/MM/yyyy HH:mm:ss',
            ).parse('04/06/2026 12:00:00'),
          );
        },
      );

      test(
        'deve lançar FormatException quando dt_cadastro for inválida',
        () {
          final json = {
            'id': '1',
            'nome': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'dt_cadastro': 'data-invalida',
            'player_id': 'player-123',
          };

          expect(
            () => UserModel.fromJson(json),
            throwsA(isA<FormatException>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter UserModel para Map<String, dynamic>',
        () {
          final date = DateFormat(
            'dd/MM/yyyy HH:mm:ss',
          ).parse('04/06/2026 12:00:00');

          final model = UserModel(
            id: '1',
            nome: 'Lázaro Alexandre',
            email: 'test@email.com',
            dtCadastro: date,
            playerId: 'player-123',
          );

          final result = model.toJson();

          expect(
            result,
            {
              'id': '1',
              'nome': 'Lázaro Alexandre',
              'email': 'test@email.com',
              'dt_cadastro': date.toIso8601String(),
              'player_id': 'player-123',
            },
          );
        },
      );

      test(
        'deve converter UserModel para Map com player_id nulo',
        () {
          final model = UserModel(
            id: '1',
            nome: 'Lázaro Alexandre',
            email: 'test@email.com',
            dtCadastro: DateFormat(
              'dd/MM/yyyy HH:mm:ss',
            ).parse('04/06/2026 12:00:00'),
          );

          final result = model.toJson();

          expect(result['player_id'], isNull);
        },
      );
    });
  });
}