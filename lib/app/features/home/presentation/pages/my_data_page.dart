import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/images/image_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/bancario/bancario_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/cartao_frota/cartao_frota_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa/pessoa_controller.dart';
import 'package:gestop/app/features/home/presentation/widgets/lists/list_all_cartao_frota_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

class MyDataPage extends StatefulWidget {
  const MyDataPage({super.key});

  @override
  State<MyDataPage> createState() => _MyDataPageState();
}

class _MyDataPageState extends State<MyDataPage> {
  final pessoaController = Injector.get<PessoaController>();
  final bancarioController = Injector.get<BancarioController>();
  final cartaoFrotaController = Injector.get<CartaoFrotaController>();

  @override
  void initState() {
    super.initState();
    init();
  }

  @override
  void dispose() {
    pessoaController.clean();
    bancarioController.clean();
    super.dispose();
  }

  Future<void> init() async {
    await pessoaController.showGeneralInformation();
    await pessoaController.showGestaoFrota();
    await bancarioController.showMe();
    await cartaoFrotaController.listMe();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => init(),
        child: LayoutBuilder(
          builder: (context, constraints) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: SizeToken.md),
                  ContentDefault(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Observer(
                          builder: (context) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    TextHeadlineH2(text: TextConstant.myData),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: SizeToken.md,
                      bottom: SizeToken.xs,
                    ),
                    child: DividerDefault(),
                  ),
                  ContentDefault(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: SizeToken.xs,
                      children: [
                        TextButtonIconLargeInfo(
                          text: TextConstant.generalInformation,
                          icon: IconConstant.person,
                        ),
                        Observer(
                          builder: (context) {
                            if (pessoaController.isLoading) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            if (pessoaController.isServerError) {
                              return Padding(
                                padding: const EdgeInsets.all(SizeToken.md),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: BannerDefault(
                                      image: ImageConstant.serverError,
                                      text: TextConstant.serverError,
                                    ),
                                  ),
                                ),
                              );
                            }

                            final person = pessoaController.person;

                            if (person == null) {
                              return Padding(
                                padding: const EdgeInsets.all(SizeToken.md),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: BannerDefault(
                                      image: ImageConstant.empty,
                                      text: TextConstant.dataNotFound,
                                    ),
                                  ),
                                ),
                              );
                            }
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: SizeToken.xs,
                              children: [
                                Column(
                                  children: [
                                    TextLabelL4Dark(
                                      text: "${TextConstant.name}:",
                                    ),
                                    TextBodyB1SemiDark(
                                      text: person.nome.toString(),
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextLabelL4Dark(
                                      text: "${TextConstant.surname}:",
                                    ),
                                    TextBodyB1SemiDark(
                                      text: person.sobrenome ??
                                          TextConstant.unavailable,
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextLabelL4Dark(
                                      text: "${TextConstant.email}:",
                                    ),
                                    TextBodyB1SemiDark(
                                      text: person.email.toString(),
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextLabelL4Dark(
                                      text: "${TextConstant.phoneOnly}:",
                                    ),
                                    TextBodyB1SemiDark(
                                      text:
                                          person.telemovel ??
                                          TextConstant.unavailable,
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: SizeToken.md,
                      bottom: SizeToken.xs,
                    ),
                    child: DividerDefault(),
                  ),
                  ContentDefault(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: SizeToken.xs,
                      children: [
                        TextButtonIconLargeInfo(
                          text: TextConstant.bankDetails,
                          icon: IconConstant.accountBalanceSolid,
                        ),
                        Observer(
                          builder: (context) {
                            if (bancarioController.isLoading) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            if (bancarioController.isServerError) {
                              return Padding(
                                padding: const EdgeInsets.all(SizeToken.md),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: BannerDefault(
                                      image: ImageConstant.empty,
                                      text: TextConstant.dataNotFound,
                                    ),
                                  ),
                                ),
                              );
                            }
                            final bank = bancarioController.bank;
                            if (bank == null) {
                              return Padding(
                                padding: const EdgeInsets.all(SizeToken.md),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: BannerDefault(
                                      image: ImageConstant.empty,
                                      text: TextConstant.dataNotFound,
                                    ),
                                  ),
                                ),
                              );
                            }
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: SizeToken.xs,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextLabelL4Dark(
                                      text: "${TextConstant.iban}:",
                                    ),
                                    TextBodyB1SemiDark(
                                      text: bank.iban.toString(),
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextLabelL4Dark(
                                      text: "${TextConstant.recipient}:",
                                    ),
                                    TextBodyB1SemiDark(
                                      text: bank.beneficiario.toString(),
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextLabelL4Dark(
                                      text: "${TextConstant.mbWay}:",
                                    ),
                                    TextBodyB1SemiDark(
                                      text: bank.mbway.toString(),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: SizeToken.md,
                      bottom: SizeToken.xs,
                    ),
                    child: DividerDefault(),
                  ),
                  ContentDefault(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: SizeToken.xs,
                      children: [
                        TextButtonIconLargeInfo(
                          text: TextConstant.fleetManagement,
                          icon: IconConstant.directionsCar,
                        ),
                        Observer(
                          builder: (context) {
                            if (pessoaController.isLoading) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            if (pessoaController.isServerError) {
                              return Padding(
                                padding: const EdgeInsets.all(SizeToken.md),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: BannerDefault(
                                      image: ImageConstant.serverError,
                                      text: TextConstant.serverError,
                                    ),
                                  ),
                                ),
                              );
                            }
                            final fleetPerson = pessoaController.fleetPerson;
                            if (fleetPerson == null) {
                              return Padding(
                                padding: const EdgeInsets.all(SizeToken.md),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: BannerDefault(
                                      image: ImageConstant.empty,
                                      text: TextConstant.dataNotFound,
                                    ),
                                  ),
                                ),
                              );
                            }
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: SizeToken.xs,
                              children: [
                                // Row(
                                //   mainAxisAlignment:
                                //       MainAxisAlignment.spaceBetween,
                                //   spacing: SizeToken.sm,
                                //   children: [
                                //     Expanded(
                                //       child: Column(
                                //         mainAxisAlignment:
                                //             MainAxisAlignment.start,
                                //         crossAxisAlignment:
                                //             CrossAxisAlignment.start,
                                //         children: [
                                //           TextLabelL4Dark(
                                //             text:
                                //                 "${TextConstant.fleetManager}:",
                                //           ),
                                //           TextBodyB1SemiDark(
                                //             text: fleetPerson.gestorFrota
                                //                 .toString(),
                                //           ),
                                //         ],
                                //       ),
                                //     ),
                                //     Expanded(
                                //       child: Column(
                                //         mainAxisAlignment:
                                //             MainAxisAlignment.start,
                                //         crossAxisAlignment:
                                //             CrossAxisAlignment.start,
                                //         children: [
                                //           TextLabelL4Dark(
                                //             text: "${TextConstant.manager}:",
                                //           ),
                                //           TextBodyB1SemiDark(
                                //             text: fleetPerson.gestor.toString(),
                                //           ),
                                //         ],
                                //       ),
                                //     ),
                                //   ],
                                // ),
                                // Row(
                                //   mainAxisAlignment:
                                //       MainAxisAlignment.spaceBetween,
                                //   spacing: SizeToken.sm,
                                //   children: [
                                //     Expanded(
                                //       child: Column(
                                //         mainAxisAlignment:
                                //             MainAxisAlignment.start,
                                //         crossAxisAlignment:
                                //             CrossAxisAlignment.start,
                                //         children: [
                                //           TextLabelL4Dark(
                                //             text:
                                //                 "${TextConstant.paymentSplit}:",
                                //           ),
                                //           TextBodyB1SemiDark(
                                //             text: fleetPerson.splitPagamento
                                //                 .toString(),
                                //           ),
                                //         ],
                                //       ),
                                //     ),

                                //     Expanded(
                                //       child: Column(
                                //         mainAxisAlignment:
                                //             MainAxisAlignment.start,
                                //         crossAxisAlignment:
                                //             CrossAxisAlignment.start,
                                //         children: [
                                //           TextLabelL4Dark(
                                //             text: "${TextConstant.percentage}:",
                                //           ),
                                //           TextBodyB1SemiDark(
                                //             text: fleetPerson.porcentagem
                                //                 .toString(),
                                //           ),
                                //         ],
                                //       ),
                                //     ),
                                //   ],
                                // ),

                                // Row(
                                //   mainAxisAlignment:
                                //       MainAxisAlignment.spaceBetween,
                                //   spacing: SizeToken.sm,
                                //   children: [
                                //     Expanded(
                                //       child: Column(
                                //         mainAxisAlignment:
                                //             MainAxisAlignment.start,
                                //         crossAxisAlignment:
                                //             CrossAxisAlignment.start,
                                //         children: [
                                //           TextLabelL4Dark(
                                //             text: "${TextConstant.type}:",
                                //           ),
                                //           TextBodyB1SemiDark(
                                //             text: fleetPerson.splitTipo
                                //                 .toString(),
                                //           ),
                                //         ],
                                //       ),
                                //     ),
                                //     Expanded(
                                //       child: Column(
                                //         mainAxisAlignment:
                                //             MainAxisAlignment.start,
                                //         crossAxisAlignment:
                                //             CrossAxisAlignment.start,
                                //         children: [
                                //           TextLabelL4Dark(text: "€ / %:"),
                                //           TextBodyB1SemiDark(
                                //             text: fleetPerson.splitValor
                                //                 .toString(),
                                //           ),
                                //         ],
                                //       ),
                                //     ),
                                //   ],
                                // ),

                                // Column(
                                //   mainAxisAlignment: MainAxisAlignment.start,
                                //   crossAxisAlignment: CrossAxisAlignment.start,
                                //   children: [
                                //     TextLabelL4Dark(
                                //       text: "${TextConstant.favored}:",
                                //     ),
                                //     TextBodyB1SemiDark(
                                //       text: fleetPerson.splitFavorecido
                                //           .toString(),
                                //     ),
                                //   ],
                                // ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  // Padding(
                  //   padding: const EdgeInsets.only(top: SizeToken.lg),
                  //   child: ListAllCartaoFrotaWidget(),
                  // ),
                  ListAllCartaoFrotaWidget(),
                ],
              ),
              SizedBox(height: SizeToken.lg),
            ],
          ),
        ),
      ),
    );
  }
}
