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

class CardGroupVehicleDocumentsWidget extends StatelessWidget {
  CardGroupVehicleDocumentsWidget({super.key});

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

        final dav = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [13, 28],
        );

        final inspencao = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [22],
        );

        final certidaoCedencia = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [12],
        );

        final contaKm = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [18],
        );

        final declarcaoCirculacaoKm = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [19],
        );

        final seguro = _obterStatusEData(
          documentosEnviados: docsEnviados,
          idsEsperados: [14, 15, 17, 23, 27],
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
                      text: TextConstant.vehicleDocuments,
                      icon: IconConstant.directionsCar,
                    ),
                  ),
                  LabelTextPrimary(text: TextConstant.countDocuments(11)),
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
                      documentStatusEnum: dav.status,
                      title: TextConstant.dav,
                      subtitle: dav.dataEnviado ?? '...',
                      leadingIcon: IconConstant.idCardSolid,
                      onTap: () {
                        if ((dav.status == DocumentStatusEnum.PENDENTE) ||
                            (dav.status == DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [13, 28],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),

                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      documentStatusEnum: certidaoCedencia.status,
                      title: TextConstant.letterAssignment,
                      subtitle: certidaoCedencia.dataEnviado ?? '...',
                      leadingIcon: IconConstant.directionsCar,
                      onTap: () {
                        if ((certidaoCedencia.status ==
                                DocumentStatusEnum.PENDENTE) ||
                            (certidaoCedencia.status ==
                                DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [12],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),

                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      replacePendingSubtitleText: TextConstant.onlyHasDav,
                      documentStatusEnum: declarcaoCirculacaoKm.status,
                      title: TextConstant.declarationMovement,
                      subtitle: declarcaoCirculacaoKm.dataEnviado ?? '...',
                      leadingIcon: IconConstant.handshakeSolid,
                      onTap: () {
                        if ((declarcaoCirculacaoKm.status ==
                                DocumentStatusEnum.PENDENTE) ||
                            (declarcaoCirculacaoKm.status ==
                                DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [19],
                              'insurance': false,
                            },
                          );
                        }
                      },
                    ),

                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      documentStatusEnum: contaKm.status,
                      title: TextConstant.photographOdometer,
                      subtitle: contaKm.dataEnviado ?? '...',
                      leadingIcon: IconConstant.photoCameraSolid,
                      onTap: () {
                        if ((contaKm.status == DocumentStatusEnum.PENDENTE) ||
                            (contaKm.status == DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [18],
                              'insurance': true,
                            },
                          );
                        }
                      },
                    ),

                    const DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      trailing: PopupMenuItemExtraWidget(
                        menuIcon: IconMediumSemiDark(
                          icon: IconConstant.moreVert,
                          padding: 0,
                        ),
                        firstLabel: TextConstant.sendPhotoExtra,
                        firstIcon: IconConstant.photoCamera,
                        firtOnTap: () => context.push(
                          '/document/register/filter',
                          extra: {
                            'expectedIds': [29],
                            'insurance': true,
                          },
                        ),
                      ),
                      documentStatusEnum: seguro.status,
                      title: TextConstant.vehiclePhotos,
                      subtitle: seguro.dataEnviado ?? '...',
                      leadingIcon: IconConstant.verifieldUserSolid,
                      onTap: () {
                        if ((seguro.status == DocumentStatusEnum.PENDENTE) ||
                            (seguro.status == DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [14, 15, 17, 23, 27],
                              'insurance': true,
                            },
                          );
                        }
                      },
                    ),
                    DividerDefault(thickness: 0.3, height: 0),
                    CardItemMenuStatusDocumentWidget(
                      trailing: inspencao.status == DocumentStatusEnum.VALIDADO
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
                                  'expectedIds': [22],
                                  'insurance': true,
                                },
                              ),
                            )
                          : null,
                      borderRadiusOnTap: BorderRadius.only(
                        bottomLeft: Radius.circular(SizeToken.sm),
                        bottomRight: Radius.circular(SizeToken.sm),
                      ),
                      documentStatusEnum: inspencao.status,
                      title: TextConstant.inspection,
                      subtitle: inspencao.dataEnviado ?? '...',
                      leadingIcon: IconConstant.eyeglasses,
                      onTap: () {
                        if ((inspencao.status == DocumentStatusEnum.PENDENTE) ||
                            (inspencao.status == DocumentStatusEnum.EXPIRADO)) {
                          context.push(
                            '/document/register/filter',
                            extra: {
                              'expectedIds': [22],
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
