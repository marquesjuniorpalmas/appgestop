import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/features/home/data/mappers/user_player_id_mapper.dart';
import 'package:gestop/app/features/home/domain/params/user/update_player_id_param.dart';

void main() {
  group('UserPlayerIdMapper', () {
    test('deve converter UpdatePlayerIdParam para Map', () {
      final param = UpdatePlayerIdParam(
        playerId: 'player-123',
      );

      expect(param.toMap(), {
        'player_id': 'player-123',
      });
    });

    test('deve preservar letras maiúsculas e minúsculas', () {
      final param = UpdatePlayerIdParam(
        playerId: 'Player-ABC-123',
      );

      expect(param.toMap(), {
        'player_id': 'Player-ABC-123',
      });
    });

    test('deve preservar playerId vazio', () {
      final param = UpdatePlayerIdParam(
        playerId: '',
      );

      expect(param.toMap(), {
        'player_id': '',
      });
    });

    test('deve preservar caracteres especiais', () {
      final param = UpdatePlayerIdParam(
        playerId: 'player@#\$%123',
      );

      expect(param.toMap(), {
        'player_id': 'player@#\$%123',
      });
    });

    test('deve retornar Map<String, dynamic>', () {
      final param = UpdatePlayerIdParam(
        playerId: 'player-123',
      );

      final result = param.toMap();

      expect(result, isA<Map<String, dynamic>>());
    });
  });
}