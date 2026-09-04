import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/auth/domain/entites/sistem_unit_entity.dart';
import 'package:gestop/app/features/auth/domain/repositories/system_unit_repository.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/system_unit/system_unit_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class SystemUnitRepositoryMock extends Mock implements SystemUnitRepository {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

void main() {
  late SystemUnitRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late SystemUnitViewmodel viewmodel;

  setUp(() {
    repositoryMock = SystemUnitRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = SystemUnitViewmodel(
      systemUnitRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('SystemUnitViewmodel', () {
    const tSystemUnit = SystemUnitEntity(
      id: 1,
      name: 'Unidade Central',
    );

    const tSystemUnitList = [
      tSystemUnit,
      SystemUnitEntity(id: 2, name: 'Unidade Filial'),
    ];

    group('setSystemUnit', () {
      test('deve definir a unidade selecionada corretamente', () async {
        await viewmodel.setSystemUnit(tSystemUnit);

        expect(viewmodel.systemUnit, equals(tSystemUnit));
        expect(viewmodel.systemUnit?.id, equals(1));
        expect(viewmodel.systemUnit?.name, equals('Unidade Central'));
      });
    });

    group('clean', () {
      test('deve limpar a unidade selecionada tornando-a null', () async {
        viewmodel.systemUnit = tSystemUnit;

        await viewmodel.clean();

        expect(viewmodel.systemUnit, isNull);
      });
    });

    group('listAll', () {
      test(
        'deve carregar a lista de unidades com sucesso e atualizar os estados',
        () async {
          when(
            () => repositoryMock.listAll(),
          ).thenAnswer((_) async => const Success(tSystemUnitList));

          await viewmodel.listAll();

          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.systemUnits, equals(tSystemUnitList));
          expect(viewmodel.systemUnits?.length, equals(2));

          verify(() => repositoryMock.listAll()).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve exibir mensagem de erro customizada em falha 422 ao listar unidades',
        () async {
          when(() => repositoryMock.listAll()).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorSystemUnitListMessage,
                statusCode: 422,
              ),
            ),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.listAll();

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.systemUnits, isNull);

          verify(() => repositoryMock.listAll()).called(1);
          verify(
            () => messageMock.showMessageError(
              TextConstant.errorSystemUnitListMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir mensagem de erro de servidor quando ocorrer erro 500 ao listar unidades',
        () async {
          when(() => repositoryMock.listAll()).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorServerMessage,
                statusCode: 500,
              ),
            ),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.listAll();

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

          verify(() => repositoryMock.listAll()).called(1);
          verify(
            () => messageMock.showMessageError(TextConstant.serverError),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando a falha não for uma RestException',
        () async {
          when(
            () => repositoryMock.listAll(),
          ).thenAnswer((_) async => Failure(Exception()));

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.listAll();

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

          verify(() => repositoryMock.listAll()).called(1);
          verify(
            () => messageMock.showMessageError(TextConstant.unexpectedError),
          ).called(1);
        },
      );
    });
  });
}