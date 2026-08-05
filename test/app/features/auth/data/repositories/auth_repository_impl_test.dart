import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';
import 'package:gestop/app/core/value_objects/phone_value_object.dart';
import 'package:gestop/app/features/auth/data/mappers/auth_mapper.dart';
import 'package:gestop/app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_register_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_token_param.dart';
import 'package:gestop/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late AuthRepository repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = AuthRepositoryImpl(clientService: clientService);
  });

  group('AuthRepositoryImpl', () {
    group('login', () {
      late AuthLoginParam input;

      setUp(() {
        input = AuthLoginParam(
          email: EmailValueObject('test@email.com'),
          password: '123456',
        );
      });

      test(
        'deve retornar Success<String> quando login for realizado com sucesso',
        () async {
          when(() => clientService.post(any(), any())).thenAnswer(
            (_) async => Response(
              requestOptions: RequestOptions(path: ''),
              data: {'token': 'abc123'},
            ),
          );

          final result = await repository.login(input);

          expect(result.isSuccess(), isTrue);
          expect(result.getOrNull(), 'abc123');

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );

      test('deve retornar Failure com status 401', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.login(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
        expect(error.message, TextConstant.errorLoginMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test('deve retornar Failure com status 403', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 403,
            ),
          ),
        );

        final result = await repository.login(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 403);
        expect(error.message, TextConstant.errorForbiddenMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test(
        'deve retornar Failure com mensagem customizada quando status for 422',
        () async {
          when(() => clientService.post(any(), any())).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              response: Response(
                requestOptions: RequestOptions(path: ''),
                statusCode: 422,
              ),
            ),
          );

          final result = await repository.login(input);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorLoginMessage);

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );

      test('deve retornar Failure com status 500', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.login(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientService.post(any(), any()),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.login(input);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);
          expect(error.message, TextConstant.errorServerMessage);

          verify(() => clientService.post(any(), input.toMap())).called(1);
        },
      );
    });

    group('logout', () {
      test(
        'deve retornar Success<Unit> quando logout for realizado com sucesso',
        () async {
          when(
            () => clientService.post(
              any(),
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenAnswer(
            (_) async => Response(requestOptions: RequestOptions(path: '')),
          );

          final result = await repository.logout();

          expect(result.isSuccess(), isTrue);
          expect(result.getOrNull(), unit);

          verify(
            () => clientService.post(any(), null, requiresAuth: true),
          ).called(1);
        },
      );

      test('deve retornar Failure com status 401', () async {
        when(
          () => clientService.post(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.logout();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
        expect(error.message, TextConstant.errorSessionLoginMessage);
      });

      test('deve retornar Failure com status 403', () async {
        when(
          () => clientService.post(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 403,
            ),
          ),
        );

        final result = await repository.logout();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 403);
        expect(error.message, TextConstant.errorForbiddenMessage);
      });

      test(
        'deve retornar Failure com mensagem customizada quando status for 422',
        () async {
          when(
            () => clientService.post(
              any(),
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              response: Response(
                requestOptions: RequestOptions(path: ''),
                statusCode: 422,
              ),
            ),
          );

          final result = await repository.logout();

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorLogoutMessage);
        },
      );

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientService.post(
              any(),
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.logout();

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);
          expect(error.message, TextConstant.errorServerMessage);
        },
      );
    });

    group('validatingToken', () {
      late AuthTokenParam input;

      setUp(() {
        input = AuthTokenParam(token: 'abc123');
      });

      test('deve retornar Success<bool>', () async {
        when(() => clientService.post(any(), any())).thenAnswer(
          (_) async =>
              Response(requestOptions: RequestOptions(path: ''), data: true),
        );

        final result = await repository.validatingToken(input);

        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull(), isTrue);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      });

      test('deve retornar Failure com DioException', () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.validatingToken(input);

        expect(result.isError(), isTrue);
        expect(result.exceptionOrNull(), isNotNull);
      });

      test('deve retornar Failure sem response', () async {
        when(
          () => clientService.post(any(), any()),
        ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

        final result = await repository.validatingToken(input);

        expect(result.isError(), isTrue);
        expect(result.exceptionOrNull(), isNotNull);
      });
    });
  });

  group('register', () {
    late AuthRegisterParam input;
    late AuthRegisterParam inputWithoutPhone;

    setUp(() {
      input = AuthRegisterParam(
        name: 'Lázaro Alexandre',
        surname: 'Alexandre',
        email: EmailValueObject('test@email.com'),
        telemovel: PhoneValueObject('+351917086042'),
        password: PasswordValueObject('123456'),
      );

      inputWithoutPhone = AuthRegisterParam(
        name: 'Lázaro Alexandre',
        surname: 'Alexandre',
        email: EmailValueObject('test@email.com'),
        telemovel: null,
        password: PasswordValueObject('123456'),
      );
    });

    test(
      'deve retornar Success<Unit> quando registro for realizado com sucesso (com telefone)',
      () async {
        when(() => clientService.post(any(), any())).thenAnswer(
          (_) async => Response(requestOptions: RequestOptions(path: '')),
        );

        final result = await repository.register(input);

        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull(), unit);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      },
    );

    test(
      'deve retornar Success<Unit> quando registro for realizado com sucesso sem telefone',
      () async {
        when(() => clientService.post(any(), any())).thenAnswer(
          (_) async => Response(requestOptions: RequestOptions(path: '')),
        );

        final result = await repository.register(inputWithoutPhone);

        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull(), unit);

        verify(() => clientService.post(any(), inputWithoutPhone.toMap())).called(1);
      },
    );

    test('deve retornar Failure com status 401', () async {
      when(() => clientService.post(any(), any())).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: ''),
          response: Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 401,
          ),
        ),
      );

      final result = await repository.register(input);

      expect(result.isError(), isTrue);

      final error = result.exceptionOrNull() as RestException;

      expect(error.statusCode, 401);
      expect(error.message, TextConstant.errorSessionLoginMessage);

      verify(() => clientService.post(any(), input.toMap())).called(1);
    });

    test('deve retornar Failure com status 403', () async {
      when(() => clientService.post(any(), any())).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: ''),
          response: Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 403,
          ),
        ),
      );

      final result = await repository.register(input);

      expect(result.isError(), isTrue);

      final error = result.exceptionOrNull() as RestException;

      expect(error.statusCode, 403);
      expect(error.message, TextConstant.errorForbiddenMessage);

      verify(() => clientService.post(any(), input.toMap())).called(1);
    });

    test(
      'deve retornar Failure com mensagem customizada quando status for 422',
      () async {
        when(() => clientService.post(any(), any())).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 422,
            ),
          ),
        );

        final result = await repository.register(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(error.message, TextConstant.errorRegisterMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      },
    );

    test('deve retornar Failure com status 500', () async {
      when(() => clientService.post(any(), any())).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: ''),
          response: Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 500,
          ),
        ),
      );

      final result = await repository.register(input);

      expect(result.isError(), isTrue);

      final error = result.exceptionOrNull() as RestException;

      expect(error.statusCode, 500);
      expect(error.message, TextConstant.errorServerMessage);

      verify(() => clientService.post(any(), input.toMap())).called(1);
    });

    test(
      'deve retornar Failure com status 500 quando DioException não possuir response',
      () async {
        when(
          () => clientService.post(any(), any()),
        ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

        final result = await repository.register(input);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);

        verify(() => clientService.post(any(), input.toMap())).called(1);
      },
    );
  });

  group('deleteAccount', () {
      test(
        'deve retornar Success<Unit> quando a desativação for realizada com sucesso',
        () async {
          when(
            () => clientService.patch(
              any(),
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenAnswer(
            (_) async => Response(requestOptions: RequestOptions(path: '')),
          );

          final result = await repository.deleteAccount();

          expect(result.isSuccess(), isTrue);
          expect(result.getOrNull(), unit);

          verify(
            () => clientService.patch(any(), null, requiresAuth: true),
          ).called(1);
        },
      );

      test('deve retornar Failure com status 500 quando houver um erro na requisição', () async {
        when(
          () => clientService.patch(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.deleteAccount();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);
      });
    });
}