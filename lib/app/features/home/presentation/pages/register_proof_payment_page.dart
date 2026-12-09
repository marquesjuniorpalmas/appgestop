// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/features/home/domain/enums/status_reserva_carro_enum.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_proof.dart';
import 'package:gestop/app/features/home/presentation/controller/reserva_carro/reserva_carro_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/forms/reserva_carro_comprovante_pagamento_form.dart';

class RegisterProofPaymentPage extends StatefulWidget {
  final int id;
  const RegisterProofPaymentPage({super.key, required this.id});

  @override
  State<RegisterProofPaymentPage> createState() =>
      _RegisterProofPaymentPageState();
}

class _RegisterProofPaymentPageState extends State<RegisterProofPaymentPage> {
  final localUploadController = Injector.get<LocalUploadController>();
  final reservaCarroController = Injector.get<ReservaCarroController>();

  @override
  void dispose() {
    clearForm();
    super.dispose();
  }

  void clearForm() {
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
                                  children: [
                                    IconButtonLargeDark(
                                      onTap: () {
                                        context.pop();
                                      },
                                      icon: IconConstant.arrowLeft,
                                    ),
                                    const SizedBox(width: SizeToken.sm),
                                    Expanded(
                                      child: TextHeadlineH2(
                                        text: TextConstant
                                            .sendFillOutFormWithFileProofPayment,
                                      ),
                                    ),
                                  ],
                                ),
                                TextLabelL3Dark(
                                  text: TextConstant
                                      .fillOutFormWithFileProofPayment,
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
                                        return ReservaCarroComprovantePagamentoForm();
                                      },
                                    ),
                                    Observer(
                                      builder: (_) {
                                        return SizedBox(
                                          width: double.infinity,
                                          child: ButtonSmallDark(
                                            isLoading: reservaCarroController
                                                .isLoading,
                                            text: TextConstant.send,
                                            onPressed: () async {
                                              await localUploadController
                                                  .clicked();
                                              if (localUploadController.file !=
                                                  null) {
                                                final data =
                                                    ReservaCarroUpdateProof(
                                                      id: widget.id,
                                                      comprovante:
                                                          localUploadController
                                                              .file!,
                                                    );

                                                try {
                                                  await reservaCarroController
                                                      .updateProof(data);

                                                  context.pop();
                                                  context.push(
                                                    '/reservation-car/me',
                                                    extra: StatusReservaCarroEnum
                                                        .RESERVADO_PARCIALMENTE
                                                        .status,
                                                  );
                                                } finally {
                                                  clearForm();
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
