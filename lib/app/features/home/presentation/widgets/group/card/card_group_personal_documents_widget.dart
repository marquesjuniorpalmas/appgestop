import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';
import 'package:gestop/app/features/home/domain/enums/document_status_enum.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/popup/menu/popup_menu_item_extra_widget.dart';
import 'package:gestop/app/features/home/presentation/widgets/status_document/card_item_menu_status_document_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class CardGroupPersonalDocumentsWidget extends StatelessWidget {
  CardGroupPersonalDocumentsWidget({super.key});

  final pessoaDocumentoController = Injector.get<PessoaDocumentoController>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        if (pessoaDocumentoController.isLoading) {
          return const SizedBox(
            height: 100,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final docsEnviados =
            pessoaDocumentoController.personDocumentsActived ?? [];

        final cartaoCidadao = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [6, 7],
        );

        final cartaConducao = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [8, 9],
        );

        final certificadoTvde = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [10],
        );

        final comprovativoMorada = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [20],
        );

        final comprovativoIban = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [24],
        );

        final comprovativoUber = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [25],
        );

        final comprovativoBolt = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [26],
        );

        final certidaoCriminal = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [11],
        );

        return ContentDefault(
          child: Column(
            spacing: SizeToken.xs,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: SizeToken.sm,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: TextButtonIconLargeInfo(
                      text: TextConstant.personalDocuments,
                      icon: IconConstant.person,
                    ),
                  ),
                  LabelTextPrimary(text: TextConstant.countDocuments(10)),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(SizeToken.sm),
                  border: Border.all(
                    color: ColorToken.dark.withValues(alpha: 0.25),
                    width: 0.3,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CardItemMenuStatusDocumentWidget(
                      borderRadiusOnTap: BorderRadius.only(
                        topLeft: Radius.circular(SizeToken.sm),
                        topRight: Radius.circular(SizeToken.sm),
                      ),
                      documentStatusEnum: cartaoCidadao.status,
                      title: TextConstant.citizenCard,
                      subtitle: cartaoCidadao.dataEnviado ?? '...',
                      leadingIcon: IconConstant.badgeSolid,
                      onTap: () {
                        if ((cartaoCidadao.status ==
                                DocumentStatusEnum.PENDENTE) ||
                            (cartaoCidadao.status ==
                                DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [6, 7],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),
                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      documentStatusEnum: cartaConducao.status,
                      title: TextConstant.driverLicense,
                      subtitle: cartaConducao.dataEnviado ?? '...',
                      leadingIcon: IconConstant.airportShuttle,
                      onTap: () {
                        if ((cartaConducao.status ==
                                DocumentStatusEnum.PENDENTE) ||
                            (cartaConducao.status ==
                                DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [8, 9],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),
                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      documentStatusEnum: certificadoTvde.status,
                      title: TextConstant.tvdeCertificate,
                      subtitle: certificadoTvde.dataEnviado ?? '...',
                      leadingIcon: IconConstant.verifieldUserSolid,
                      onTap: () {
                        if ((certificadoTvde.status ==
                                DocumentStatusEnum.PENDENTE) ||
                            (certificadoTvde.status ==
                                DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [10],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),
                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      trailing:
                          certidaoCriminal.status == DocumentStatusEnum.VALIDADO
                          ? PopupMenuItemExtraWidget(
                              menuIcon: IconMediumSemiDark(
                                icon: IconConstant.moreVert,
                                padding: 0,
                              ),
                              firstLabel: TextConstant.resendDoc,
                              firstIcon: IconConstant.docs,
                              firtOnTap: () => context.push(
                                '/document/register/filter',
                                extra: {
                                  'expectedIds': [11],
                                  'insurance': true,
                                },
                              ),
                            )
                          : null,
                      documentStatusEnum: certidaoCriminal.status,
                      title: TextConstant.criminalRecord,
                      subtitle: certidaoCriminal.dataEnviado ?? '...',
                      leadingIcon: IconConstant.gavel,
                      onTap: () {
                        if ((certidaoCriminal.status ==
                                DocumentStatusEnum.PENDENTE) ||
                            (certidaoCriminal.status ==
                                DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [11],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),
                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      documentStatusEnum: comprovativoIban.status,
                      title: TextConstant.proofIban,
                      subtitle: comprovativoIban.dataEnviado ?? '...',
                      leadingIcon: IconConstant.docsSolid,
                      onTap: () {
                        if ((comprovativoIban.status ==
                                DocumentStatusEnum.PENDENTE) ||
                            (comprovativoIban.status ==
                                DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [24],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),
                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      documentStatusEnum: comprovativoUber.status,
                      title: TextConstant.proofUber,
                      subtitle: comprovativoUber.dataEnviado ?? '...',
                      leadingIcon: IconConstant.localTaxi,
                      onTap: () {
                        if ((comprovativoUber.status ==
                                DocumentStatusEnum.PENDENTE) ||
                            (comprovativoUber.status ==
                                DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [25],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),
                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      documentStatusEnum: comprovativoBolt.status,
                      title: TextConstant.proofBolt,
                      subtitle: comprovativoBolt.dataEnviado ?? '...',
                      leadingIcon: IconConstant.bolt,
                      onTap: () {
                        if ((comprovativoBolt.status ==
                                DocumentStatusEnum.PENDENTE) ||
                            (comprovativoBolt.status ==
                                DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [26],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),
                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      borderRadiusOnTap: BorderRadius.only(
                        bottomLeft: Radius.circular(SizeToken.sm),
                        bottomRight: Radius.circular(SizeToken.sm),
                      ),
                      documentStatusEnum: comprovativoMorada.status,
                      title: TextConstant.proofAddress,
                      subtitle: comprovativoMorada.dataEnviado ?? '...',
                      leadingIcon: IconConstant.homeSolid,
                      onTap: () {
                        if ((comprovativoMorada.status ==
                                DocumentStatusEnum.PENDENTE) ||
                            (comprovativoMorada.status ==
                                DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [20],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  _DocumentStatusResult _obterStatusEData({
    required List<PessoaDocumentoEntity> documentosEnviados,
    required List<int> idsEsperados,
  }) {
    final docsFiltrados = documentosEnviados
        .where(
          (doc) =>
              doc.tipoDocumentosId != null &&
              idsEsperados.contains(doc.tipoDocumentosId),
        )
        .toList();

    if (docsFiltrados.isEmpty) {
      return _DocumentStatusResult(status: DocumentStatusEnum.PENDENTE);
    }

    final ultimaData = docsFiltrados
        .map((e) => e.dataEnviado)
        .whereType<String>()
        .lastOrNull;

    final dataFormatada = DataTimeMask.toDateBr(ultimaData);

    final enviouTodosNecessarios = idsEsperados.every(
      (id) => docsFiltrados.any((doc) => doc.tipoDocumentosId == id),
    );

    if (!enviouTodosNecessarios) {
      return _DocumentStatusResult(
        status: DocumentStatusEnum.PENDENTE,
        dataEnviado: dataFormatada,
      );
    }

    final listaStatusEnum = docsFiltrados
        .map((e) => DocumentStatusEnum.fromText(e.statusDocumento))
        .toList();

    if (listaStatusEnum.contains(DocumentStatusEnum.EXPIRADO)) {
      return _DocumentStatusResult(
        status: DocumentStatusEnum.EXPIRADO,
        dataEnviado: dataFormatada,
      );
    }

    if (listaStatusEnum.contains(DocumentStatusEnum.EM_ANALISE)) {
      return _DocumentStatusResult(
        status: DocumentStatusEnum.EM_ANALISE,
        dataEnviado: dataFormatada,
      );
    }

    final todosValidados = listaStatusEnum.every(
      (s) => s == DocumentStatusEnum.VALIDADO,
    );

    if (todosValidados) {
      return _DocumentStatusResult(
        status: DocumentStatusEnum.VALIDADO,
        dataEnviado: dataFormatada,
      );
    }

    return _DocumentStatusResult(
      status: DocumentStatusEnum.PENDENTE,
      dataEnviado: dataFormatada,
    );
  }
}

class _DocumentStatusResult {
  final DocumentStatusEnum status;
  final String? dataEnviado;

  _DocumentStatusResult({required this.status, this.dataEnviado});
}
