import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/models/user_model.dart';
import 'package:gestop/app/features/home/domain/entities/user_entity.dart';

void main() {
  group('UserModel', () {
    test('deve ser uma subclasse de UserEntity', () {
      const model = UserModel(
        id: 1,
        name: 'Lázaro Alexandre',
        email: 'test@email.com',
        createdAt: '04/06/2026 12:00:00',
        playerId: 'player-123',
        reservaAtiva: true,
      );

      expect(model, isA<UserEntity>());
    });

    group('fromJson', () {
      test(
        'deve criar UserModel corretamente quando json for válido',
        () {
          final json = <String, dynamic>{
            'id': 1,
            'name': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'created_at': '04/06/2026 12:00:00',
            'player_id': 'player-123',
            'reserva_ativa': true,
          };

          final result = UserModel.fromJson(json);

          expect(result.id, 1);
          expect(result.name, 'Lázaro Alexandre');
          expect(result.email, 'test@email.com');
          expect(result.playerId, 'player-123');
          expect(result.createdAt, '04/06/2026 12:00:00');
          expect(result.reservaAtiva, isTrue);
        },
      );

      test(
        'deve criar UserModel com playerId nulo quando player_id não existir',
        () {
          final json = <String, dynamic>{
            'id': 1,
            'name': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'created_at': '04/06/2026 12:00:00',
            'reserva_ativa': false,
          };

          final result = UserModel.fromJson(json);

          expect(result.id, 1);
          expect(result.name, 'Lázaro Alexandre');
          expect(result.email, 'test@email.com');
          expect(result.playerId, isNull);
          expect(result.createdAt, '04/06/2026 12:00:00');
          expect(result.reservaAtiva, isFalse);
        },
      );

      test(
        'deve lançar TypeError quando id for String',
        () {
          final json = <String, dynamic>{
            'id': '1',
            'name': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'created_at': '04/06/2026 12:00:00',
            'player_id': 'player-123',
            'reserva_ativa': true,
          };

          expect(
            () => UserModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando name for inválido',
        () {
          final json = <String, dynamic>{
            'id': 1,
            'name': 123,
            'email': 'test@email.com',
            'created_at': '04/06/2026 12:00:00',
            'player_id': 'player-123',
            'reserva_ativa': true,
          };

          expect(
            () => UserModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando email for inválido',
        () {
          final json = <String, dynamic>{
            'id': 1,
            'name': 'Lázaro Alexandre',
            'email': 123,
            'created_at': '04/06/2026 12:00:00',
            'player_id': 'player-123',
            'reserva_ativa': true,
          };

          expect(
            () => UserModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando created_at for inválido',
        () {
          final json = <String, dynamic>{
            'id': 1,
            'name': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'created_at': 123,
            'player_id': 'player-123',
            'reserva_ativa': true,
          };

          expect(
            () => UserModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando player_id for inválido',
        () {
          final json = <String, dynamic>{
            'id': 1,
            'name': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'created_at': '04/06/2026 12:00:00',
            'player_id': 123,
            'reserva_ativa': true,
          };

          expect(
            () => UserModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando reserva_ativa for nulo ou ausente',
        () {
          final json = <String, dynamic>{
            'id': 1,
            'name': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'created_at': '04/06/2026 12:00:00',
            'player_id': 'player-123',
            'reserva_ativa': null,
          };

          expect(
            () => UserModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );

      test(
        'deve lançar TypeError quando reserva_ativa não for bool',
        () {
          final json = <String, dynamic>{
            'id': 1,
            'name': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'created_at': '04/06/2026 12:00:00',
            'player_id': 'player-123',
            'reserva_ativa': 1,
          };

          expect(
            () => UserModel.fromJson(json),
            throwsA(isA<TypeError>()),
          );
        },
      );
    });

    group('toJson', () {
      test(
        'deve converter UserModel para Map<String, dynamic>',
        () {
          const model = UserModel(
            id: 1,
            name: 'Lázaro Alexandre',
            email: 'test@email.com',
            createdAt: '22:58 08/06/2026',
            playerId: 'player-123',
            reservaAtiva: true,
          );

          final result = model.toJson();

          expect(
            result,
            {
              'id': 1,
              'name': 'Lázaro Alexandre',
              'email': 'test@email.com',
              'created_at': '22:58 08/06/2026',
              'player_id': 'player-123',
              'reserva_ativa': true,
            },
          );
        },
      );

      test(
        'deve converter UserModel para Map com player_id nulo',
        () {
          const model = UserModel(
            id: 1,
            name: 'Lázaro Alexandre',
            email: 'test@email.com',
            createdAt: '22:58 08/06/2026',
            reservaAtiva: false,
          );

          final result = model.toJson();

          expect(
            result,
            {
              'id': 1,
              'name': 'Lázaro Alexandre',
              'email': 'test@email.com',
              'created_at': '22:58 08/06/2026',
              'player_id': null,
              'reserva_ativa': false,
            },
          );
        },
      );
    });
  });
}