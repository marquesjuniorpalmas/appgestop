// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_update_file_param.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_register_param.dart';
import 'package:gestop/app/features/home/presentation/controller/conta/conta_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/recibos_enviados/recibos_enviados_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/forms/conta_register_form.dart';

class RegisterGreenReceiptsInvoicePage extends StatefulWidget {
  final int? id;
  const RegisterGreenReceiptsInvoicePage({super.key, this.id});

  @override
  State<RegisterGreenReceiptsInvoicePage> createState() =>
      _RegisterGreenReceiptsInvoicePageState();
}

class _RegisterGreenReceiptsInvoicePageState
    extends State<RegisterGreenReceiptsInvoicePage> {
  final localUploadController = Injector.get<LocalUploadController>();
  final formKey = GlobalKey<FormState>();
  final invoiceDateEC = TextEditingController();
  final invoiceNumberEC = TextEditingController();
  final totalValueEC = TextEditingController();
  final vatAmountEC = TextEditingController();
  final vatRateEC = TextEditingController();
  final issuerTaxIdEC = TextEditingController();
  final customerTaxIdEC = TextEditingController();
  final documentTypeEC = TextEditingController();
  final observationEC = TextEditingController();

  final contaController = Injector.get<ContaController>();
  final recibosEnviadosController = Injector.get<RecibosEnviadosController>();

  @override
  void dispose() {
    clearForm();
    super.dispose();
  }

  void clearForm() {
    invoiceDateEC.clear();
    invoiceNumberEC.clear();
    totalValueEC.clear();
    vatAmountEC.clear();
    vatRateEC.clear();
    issuerTaxIdEC.clear();
    customerTaxIdEC.clear();
    contaController.clear();
    documentTypeEC.clear();
    observationEC.clear();
    localUploadController.clearCache();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          clearForm();
        },
        child: LayoutBuilder(
          builder: (context, constraints) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              Observer(
                builder: (context) {
                  return Stack(
                    children: [
                      Column(
                        children: [
                          const SizedBox(height: SizeToken.md),
                          ContentDefault(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              spacing: SizeToken.lg,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        IconButtonLargeDark(
                                          onTap: () {
                                            context.push('/home');
                                          },
                                          icon: IconConstant.arrowLeft,
                                        ),
                                        const SizedBox(width: SizeToken.sm),
                                        TextHeadlineH2(
                                          text: TextConstant
                                              .sendingGreenReceiptsInvoices,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                TextLabelL3Dark(
                                  text: TextConstant.fillOutFormWithFileRead,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: SizeToken.sm),
                          DividerDefault(),
                          Padding(
                            padding: EdgeInsetsGeometry.symmetric(
                              horizontal: SizeToken.lg,
                              vertical: SizeToken.md,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              spacing: SizeToken.sm,
                              children: [
                                Column(
                                  spacing: SizeToken.lg,
                                  children: [
                                    Observer(
                                      builder: (context) {
                                        return ContaRegisterForm(
                                          id: widget.id,
                                          observationEC: observationEC,
                                          documentTypeEC: documentTypeEC,
                                          formKey: formKey,
                                          invoiceDateEC: invoiceDateEC,
                                          invoiceNumberEC: invoiceNumberEC,
                                          totalValueEC: totalValueEC,
                                          vatAmountEC: vatAmountEC,
                                          vatRateEC: vatRateEC,
                                          issuerTaxIdEC: issuerTaxIdEC,
                                          customerTaxIdEC: customerTaxIdEC,
                                          clearForm: () async => clearForm(),
                                        );
                                      },
                                    ),
                                    Observer(
                                      builder: (_) {
                                        return SizedBox(
                                          width: double.infinity,
                                          child: ButtonSmallDark(
                                            isLoading: recibosEnviadosController
                                                .isLoading,
                                            text: TextConstant.send,
                                            onPressed: () async {
                                              await localUploadController
                                                  .clicked();

                                              if (widget.id != null) {
                                                if (localUploadController
                                                        .file !=
                                                    null) {
                                                  final updateParam =
                                                      RecibosEnviadosUpdateFileParam(
                                                        id: widget.id!,
                                                        documento:
                                                            localUploadController
                                                                .file!,
                                                      );

                                                  try {
                                                    await recibosEnviadosController
                                                        .updateDocumento(
                                                          updateParam,
                                                        );
                                                  } finally {
                                                    clearForm();
                                                    if (context.mounted) {
                                                      context.go('/home');
                                                    }
                                                  }
                                                }
                                                return;
                                              } else {
                                                if ((formKey.currentState
                                                            ?.validate() ??
                                                        false) &&
                                                    (localUploadController
                                                            .file !=
                                                        null) &&
                                                    (contaController
                                                            .contaReadIaParam !=
                                                        null)) {
                                                  String? camposFaltantes;

                                                  if (observationEC
                                                      .text
                                                      .isNotEmpty) {
                                                    camposFaltantes =
                                                        "${contaController.contaReadIaParam?.camposNaoLidos} | OBSERVAÇÃO DO MOTORISTA: ${observationEC.text}";
                                                  } else {
                                                    camposFaltantes =
                                                        contaController
                                                            .contaReadIaParam
                                                            ?.camposNaoLidos;
                                                  }

                                                  final data = RecibosEnviadosRegisterParam(
                                                    documento:
                                                        localUploadController
                                                            .file!,
                                                    valor:
                                                        contaController
                                                                .contaReadIaParam
                                                                ?.totalValue !=
                                                            null
                                                        ? double.parse(
                                                            contaController
                                                                .contaReadIaParam!
                                                                .totalValue!,
                                                          )
                                                        : null,
                                                    descricao: contaController
                                                        .contaReadIaParam
                                                        ?.invoiceNumber,
                                                    dateCreated: contaController
                                                        .contaReadIaParam
                                                        ?.invoiceDate,
                                                    iva:
                                                        contaController
                                                                .contaReadIaParam
                                                                ?.invoiceDate !=
                                                            null
                                                        ? double.parse(
                                                            contaController
                                                                .contaReadIaParam!
                                                                .vatAmount!,
                                                          )
                                                        : null,
                                                    tipo: contaController
                                                        .contaReadIaParam
                                                        ?.tipo,
                                                    contribuinte:
                                                        contaController
                                                            .contaReadIaParam
                                                            ?.issuerTaxId,
                                                    qrcode: contaController
                                                        .contaReadIaParam
                                                        ?.qrcode,
                                                    camposFaltantes:
                                                        camposFaltantes,
                                                  );

                                                  try {
                                                    await recibosEnviadosController
                                                        .registerMe(data);
                                                  } finally {
                                                    clearForm();
                                                  }
                                                }
                                              }
                                            },
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: SizeToken.md),
                        ],
                      ),
                      if (contaController.isLoading)
                        Positioned.fill(
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 3.0, sigmaY: 3.0),
                            child: Container(
                              alignment: Alignment.center,

                              color: Colors.black.withValues(alpha: 0.35),
                              child: Container(
                                padding: const EdgeInsets.all(SizeToken.lg),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(
                                    SizeToken.md,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.25,
                                      ),
                                      blurRadius: 20,
                                      spreadRadius: 5,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const CircularProgressIndicator(),
                                    const SizedBox(height: SizeToken.md),
                                    TextLabelL4Dark(
                                      text: TextConstant.readingDocument,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
