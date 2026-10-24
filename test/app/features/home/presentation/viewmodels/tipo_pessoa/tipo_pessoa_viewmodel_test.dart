import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_pessoa_entity.dart';
import 'package:gestop/app/features/home/domain/repository/tipo_pessoa_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/tipo_pessoa/tipo_pessoa_viewmodel.dart';
import 'package:result_dart/result_dart.dart';
import 'package:mocktail/mocktail.dart';

class TipoPessoaRepositoryMock extends Mock implements TipoPessoaRepository {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

void main() {
  late TipoPessoaRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late TipoPessoaViewmodel viewmodel;

  setUp(() {
    repositoryMock = TipoPessoaRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = TipoPessoaViewmodel(
      tipoPessoaRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('TipoPessoaViewmodel', () {
    group('listAllActive', () {
      test(
        'deve obter a lista de tipos de pessoa ativos com sucesso',
        () async {
          const tTipoPessoas = [
            TipoPessoaEntity(id: 1, nome: 'Pessoa Física'),
            TipoPessoaEntity(id: 2, nome: 'Pessoa Jurídica'),
          ];

          when(
            () => repositoryMock.listAllActive(),
          ).thenAnswer(
            (_) async => const Success(tTipoPessoas),
          );

          await viewmodel.listAllActive();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.tipoPessoas, isNotNull);
          expect(viewmodel.tipoPessoas, equals(tTipoPessoas));
          expect(viewmodel.tipoPessoas!.length, 2);

          verify(
            () => repositoryMock.listAllActive(),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro e definir serverError como true quando listAllActive falhar',
        () async {
          when(
            () => repositoryMock.listAllActive(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorPersonTypeListMessage,
                statusCode: 422,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listAllActive();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.tipoPessoas, isNull);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorPersonTypeListMessage,
            ),
          ).called(1);

          verify(
            () => repositoryMock.listAllActive(),
          ).called(1);
        },
      );
    });
  });
}