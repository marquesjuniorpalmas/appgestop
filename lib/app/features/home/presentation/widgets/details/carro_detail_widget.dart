// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';

import 'package:gestop/app/core/controllers/url_files/url_files_controller.dart';
import 'package:gestop/app/core/utils/constants/icons/icon_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';
import 'package:gestop/app/features/home/domain/enums/status_carro_enum.dart';
import 'package:gestop/app/features/home/domain/enums/status_reserva_carro_enum.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_register.dart';
import 'package:gestop/app/features/home/presentation/controller/carro/carro_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/reserva_carro/reserva_carro_controller.dart';

class CarroDetailWidget extends StatefulWidget {
  final CarroEntity? data;
  final int id;
  final bool reservaAtiva;
  const CarroDetailWidget({
    super.key,
    this.data,
    required this.id,
    required this.reservaAtiva,
  });

  @override
  State<CarroDetailWidget> createState() => _ExtratoDetailWidgetState();
}

class _ExtratoDetailWidgetState extends State<CarroDetailWidget> {
  final urlFilesController = Injector.get<UrlFilesController>();
  final carController = Injector.get<CarroController>();
  final reservedCarsController = Injector.get<ReservaCarroController>();

  late bool isReserved = false;
  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await carController.listAll();
    isReserved =
        widget.data?.statusReserva != null &&
        widget.data?.statusReserva == StatusCarroEnum.RESERVADO.status;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Observer(
        builder: (context) {
          if (carController.isLoading) {
            return const SizedBox.shrink();
          }

          final carroAtual =
              carController.cars?.where((c) => c.id == widget.id).firstOrNull ??
              widget.data;

          final jaReservadoOuBloqueado =
              (carroAtual?.reservouCarro ?? false) ||
              (carroAtual?.temCarroReservado ?? false) ||
              carroAtual?.status == "2";

          if (jaReservadoOuBloqueado) {
            return const SizedBox.shrink();
          }
          return SafeArea(
            child: Container(
              height: 80,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: SizeToken.sm,
                vertical: SizeToken.xs,
              ),
              decoration: BoxDecoration(
                color: ColorToken.light,
                border: Border(
                  top: BorderSide(
                    color: ColorToken.dark.withValues(alpha: 0.3),
                    width: 0.4,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(SizeToken.xxs),
                child: Container(
                  decoration: BoxDecoration(
                    color: ColorToken.dark,
                    borderRadius: BorderRadius.circular(SizeToken.sm),
                  ),
                  child: Observer(
                    builder: (context) {
                      final bool isLoading = carController.isLoading;

                      return InkWell(
                        onTap: isLoading
                            ? null
                            : () {
                                showModalBottomSheet(
                                  isScrollControlled: true,
                                  context: context,
                                  builder: (context) => Observer(
                                    builder: (context) {
                                      return ModalSheet(
                                        iconBack: IconConstant.arrowLeft,
                                        title: TextConstant.reserveCarTitle,
                                        cancelIsDark: true,
                                        backgroundColorProgressButton:
                                            ColorToken.info,
                                        description: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          spacing: SizeToken.md,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: SizeToken.xs,
                                                  ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                spacing: SizeToken.md,
                                                children: [
                                                  TextLabelL1Dark(
                                                    text:
                                                        '${TextConstant.immediateBooking}:',
                                                  ),
                                                  TextBodyB1Dark(
                                                    text: TextConstant
                                                        .reserveCarImmediateBookingMessage,
                                                  ),
                                                ],
                                              ),
                                            ),

                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              spacing: SizeToken.md,
                                              children: [
                                                TextLabelL1Dark(
                                                  text:
                                                      '${TextConstant.application}:',
                                                ),
                                                TextBodyB1Dark(
                                                  text: TextConstant
                                                      .reserveCarApplicationMessage,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        isLoading:
                                            reservedCarsController.isLoading,
                                        cancelText:
                                            TextConstant.applicationButton,
                                        continueText:
                                            TextConstant.immediateBookingButton,

                                        cancelOnTap: () async {
                                          if (widget.reservaAtiva) {
                                            showModalBottomSheet(
                                              isScrollControlled: true,
                                              context: context,
                                              builder: (context) => Observer(
                                                builder: (context) => ModalSheet(
                                                  iconBack:
                                                      IconConstant.arrowLeft,
                                                  title: TextConstant
                                                      .youAreSureReservationOutherCarTitle,
                                                  description: TextBodyB1Dark(
                                                    text: TextConstant
                                                        .youAreSureReservationOutherCarDescription,
                                                  ),
                                                  cancelText:
                                                      TextConstant.cancel,
                                                  progressIsDark: true,
                                                  isLoading:
                                                      reservedCarsController
                                                          .isLoading,
                                                  continueText:
                                                      TextConstant.confirm,
                                                  cancelOnTap: () =>
                                                      context.pop(),
                                                  continueOnTap: () async {
                                                    final data =
                                                        ReservaCarroRegister(
                                                          carroId: widget.id,
                                                          tipoReserva:
                                                              'CANDIDATURA',
                                                        );
                                                    try {
                                                      await reservedCarsController
                                                          .register(data);
                                                      context.pop();
                                                      context.push(
                                                        '/reservation-car/me',
                                                        extra:
                                                            StatusReservaCarroEnum
                                                                .SOLICITADO
                                                                .status,
                                                      );
                                                    } catch (e) {
                                                      context.pop();
                                                    }
                                                  },
                                                ),
                                              ),
                                            );
                                          } else {
                                            final data = ReservaCarroRegister(
                                              carroId: widget.id,
                                              tipoReserva: 'CANDIDATURA',
                                            );
                                            try {
                                              await reservedCarsController
                                                  .register(data);
                                              context.pop();
                                              context.push(
                                                '/reservation-car/me',
                                                extra: StatusReservaCarroEnum
                                                    .SOLICITADO
                                                    .status,
                                              );
                                            } catch (e) {
                                              context.pop();
                                            }
                                          }
                                        },
                                        continueOnTap: () async {
                                          if (widget.reservaAtiva) {
                                            showModalBottomSheet(
                                              isScrollControlled: true,
                                              context: context,
                                              builder: (context) => Observer(
                                                builder: (context) => ModalSheet(
                                                  iconBack:
                                                      IconConstant.arrowLeft,
                                                  title: TextConstant
                                                      .youAreSureReservationOutherCarTitle,
                                                  description: TextBodyB1Dark(
                                                    text: TextConstant
                                                        .youAreSureReservationOutherCarDescription,
                                                  ),
                                                  cancelText:
                                                      TextConstant.cancel,
                                                  progressIsDark: true,
                                                  isLoading:
                                                      reservedCarsController
                                                          .isLoading,
                                                  continueText:
                                                      TextConstant.confirm,

                                                  cancelOnTap: () =>
                                                      context.pop(),
                                                  continueOnTap: () async {
                                                    final data =
                                                        ReservaCarroRegister(
                                                          carroId: widget.id,
                                                          tipoReserva:
                                                              'IMEDIATA',
                                                        );
                                                    try {
                                                      await reservedCarsController
                                                          .register(data);
                                                      context.pop();
                                                      context.push(
                                                        '/reservation-car/me',
                                                        extra: StatusReservaCarroEnum
                                                            .RESERVADO_PARCIALMENTE
                                                            .status,
                                                      );
                                                    } catch (e) {
                                                      context.pop();
                                                    }
                                                  },
                                                ),
                                              ),
                                            );
                                          } else {
                                            final data = ReservaCarroRegister(
                                              carroId: widget.id,
                                              tipoReserva: 'IMEDIATA',
                                            );
                                            try {
                                              await reservedCarsController
                                                  .register(data);
                                              context.pop();
                                              context.push(
                                                '/reservation-car/me',
                                                extra: StatusReservaCarroEnum
                                                    .RESERVADO_PARCIALMENTE
                                                    .status,
                                              );
                                            } catch (e) {
                                              context.pop();
                                            }
                                          }
                                        },
                                      );
                                    },
                                  ),
                                );
                              },
                        child: Center(
                          child: isLoading
                              ? const SizedBox(
                                  height: SizeToken.md,
                                  width: SizeToken.md,
                                  child: CircularProgressIndicator(
                                    color: ColorToken.light,
                                  ),
                                )
                              : TextButtonIconLargeLight(
                                  icon: IconConstant.carTag,

                                  text: TextConstant.rentCar.toUpperCase(),
                                ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
      body: Observer(
        builder: (context) {
          if (carController.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (carController.cars == null || carController.cars!.isEmpty) {
            return const SizedBox.shrink();
          }

          return RefreshIndicator(
            onRefresh: () async => await init(),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ImageDetail(
                    images: widget.data?.imagens.map((e) => e.imagem).toList(),
                    baseUrl: urlFilesController.currentUrl,
                    iconLeft: IconConstant.arrowLeft,
                    onTapIconLeft: () => context.pop(),
                    onImageTap: (index) {
                      final imagesList =
                          widget.data?.imagens.map((e) => e.imagem).toList() ??
                          [];
                      if (imagesList.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FullScreenImageViewer(
                              iconBack: IconConstant.arrowLeft,
                              images: imagesList,
                              baseUrl: urlFilesController.currentUrl,
                              initialIndex: index,
                            ),
                          ),
                        );
                      }
                    },
                    errorWidget: (context, url, error) {
                      if (!urlFilesController.isUsingFallback) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          urlFilesController.tryFallbackUrl();
                        });
                        return const Center(child: CircularProgressIndicator());
                      }
                      return Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const IconLargeDark(
                              icon: IconConstant.directionsCar,
                              height: 150,
                              padding: SizeToken.xs,
                            ),
                            ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: 250),
                              child: TextLabelL1Dark(
                                text: TextConstant.imageNotFound,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: SizeToken.xs),
                  ContentDefault(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: SizeToken.xs,
                        left: SizeToken.xs,
                        right: SizeToken.xs,
                      ),
                      child: Column(
                        spacing: SizeToken.xs,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            spacing: SizeToken.sm,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  spacing: SizeToken.xxs,
                                  children: [
                                    TextHeadlineH2(
                                      text:
                                          '${widget.data?.marca ?? ''} ${widget.data?.modelo ?? ''} ${widget.data?.ano ?? ''}',
                                      maxLines: 2,
                                      overflow: true,
                                    ),

                                    Wrap(
                                      spacing: SizeToken.xxs,
                                      runSpacing: SizeToken.xxs,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.start,
                                      children: [
                                        widget.data?.statusReserva != null &&
                                                widget.data?.statusReserva ==
                                                    StatusCarroEnum
                                                        .RESERVADO
                                                        .status
                                            ? LabelTextNeutral(
                                                text: TextConstant.reserved,
                                              )
                                            : LabelTextSuccess(
                                                text: TextConstant.available,
                                              ),
                                        if (widget.data?.categorias != null &&
                                            widget.data!.categorias.isNotEmpty)
                                          Wrap(
                                            spacing: SizeToken.xxs,

                                            children: widget.data!.categorias
                                                .map(
                                                  (cat) => LabelTextSecundary(
                                                    text: cat.nome,
                                                  ),
                                                )
                                                .toList(),
                                          ),
                                        if (widget.data?.tipoCombustivel !=
                                            null)
                                          LabelTextPrimary(
                                            text: widget.data!.tipoCombustivel!,
                                          ),
                                        if (widget.data?.tipoCaixa != null)
                                          LabelTextInfo(
                                            text: widget.data!.tipoCaixa!,
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.end,
                                spacing: SizeToken.xxs,
                                children: [
                                  TextHeadlineH2(
                                    text: widget.data?.valorAluguer != null
                                        ? TextConstant.monetaryValueWk(
                                            widget.data!.valorAluguer!,
                                          )
                                        : TextConstant.monetaryValueWk(0.00),
                                  ),
                                  TextLabelL4Dark(
                                    text: TextConstant.monetaryDepositValue(
                                      widget.data!.valorCaucao ?? 0.00,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: SizeToken.md,
                      bottom: SizeToken.xs,
                    ),
                    child: ContentDefault(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextButtonIconLargeInfo(
                            text: TextConstant.carDetails,
                            icon: IconConstant.construction,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(SizeToken.xs),
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  left: BorderSide(
                                    color: ColorToken.info,
                                    width: 1,
                                  ),
                                ),
                              ),
                              padding: EdgeInsets.only(
                                left: SizeToken.md,
                                right: SizeToken.xs,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: SizeToken.sm,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          spacing: SizeToken.xxs,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextLabelL4Dark(
                                              text:
                                                  "${TextConstant.registrationNumber}:",
                                            ),
                                            TextBodyB1Dark(
                                              text:
                                                  widget.data?.matricula ??
                                                  TextConstant.unavailable,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: SizeToken.xs),
                                      Expanded(
                                        child: Column(
                                          spacing: SizeToken.xxs,

                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextLabelL4Dark(
                                              text: "${TextConstant.make}:",
                                            ),
                                            TextBodyB1Dark(
                                              text:
                                                  widget.data?.marca ??
                                                  TextConstant.unavailable,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          spacing: SizeToken.xxs,

                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextLabelL4Dark(
                                              text: "${TextConstant.model}:",
                                            ),
                                            TextBodyB1Dark(
                                              text:
                                                  widget.data?.modelo ??
                                                  TextConstant.unavailable,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: SizeToken.xs),
                                      Expanded(
                                        child: Column(
                                          spacing: SizeToken.xxs,

                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextLabelL4Dark(
                                              text: "${TextConstant.year}:",
                                            ),
                                            TextBodyB1Dark(
                                              text:
                                                  widget.data?.ano
                                                      ?.toString() ??
                                                  TextConstant.unavailable,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          spacing: SizeToken.xxs,

                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextLabelL4Dark(
                                              text:
                                                  "${TextConstant.cashBoxType}:",
                                            ),
                                            TextBodyB1Dark(
                                              text:
                                                  widget.data?.tipoCaixa ??
                                                  TextConstant.unavailable,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: SizeToken.xs),
                                      Expanded(
                                        child: Column(
                                          spacing: SizeToken.xxs,

                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextLabelL4Dark(
                                              text: "${TextConstant.fuelType}:",
                                            ),
                                            TextBodyB1Dark(
                                              text:
                                                  widget
                                                      .data
                                                      ?.tipoCombustivel ??
                                                  TextConstant.unavailable,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          spacing: SizeToken.xxs,

                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextLabelL4Dark(
                                              text:
                                                  "${TextConstant.categories}:",
                                            ),
                                            Wrap(
                                              spacing: SizeToken.xs,
                                              runSpacing: SizeToken.xs,
                                              children:
                                                  widget.data?.categorias !=
                                                          null &&
                                                      widget
                                                          .data!
                                                          .categorias
                                                          .isNotEmpty
                                                  ? widget.data!.categorias
                                                        .map(
                                                          (cat) =>
                                                              LabelTextNeutral(
                                                                text: cat.nome,
                                                              ),
                                                        )
                                                        .toList()
                                                  : [
                                                      TextBodyB1Dark(
                                                        text: TextConstant
                                                            .unavailable,
                                                      ),
                                                    ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: SizeToken.xs),

                                      Expanded(
                                        child: Column(
                                          spacing: SizeToken.xxs,

                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextLabelL4Dark(
                                              text:
                                                  "${TextConstant.billingDate}:",
                                            ),
                                            TextBodyB1Dark(
                                              text:
                                                  widget
                                                      .data
                                                      ?.dataCobrancaAluguer ??
                                                  TextConstant.unavailable,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          spacing: SizeToken.xxs,

                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextLabelL4Dark(
                                              text:
                                                  "${TextConstant.estimatedAvailability}:",
                                            ),
                                            TextBodyB1Dark(
                                              text:
                                                  widget
                                                      .data
                                                      ?.dataPrevistaDisponibilidade ??
                                                  TextConstant.unavailable,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: SizeToken.xxs,
                      bottom: SizeToken.lg,
                    ),
                    child: ContentDefault(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: SizeToken.sm,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextButtonIconLargeInfo(
                                      text: TextConstant.outherOptions,
                                      icon: IconConstant.trafficJamSolid,
                                    ),
                                    LinkSeeMoreIcon(
                                      icon: IconConstant.arrowForwardIos,
                                      text: TextConstant.seeMore,
                                      onTap: () => context.push('/car'),
                                    ),
                                  ],
                                ),
                              ),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: () {
                                    final filteredCars =
                                        carController.cars
                                            ?.where(
                                              (car) => car.id != widget.id,
                                            )
                                            .toList() ??
                                        [];

                                    return List.generate(
                                      filteredCars.length > 5
                                          ? 5
                                          : filteredCars.length,
                                      (index) {
                                        final car = filteredCars[index];

                                        final bool isReserved =
                                            car.statusReserva != null &&
                                            car.statusReserva ==
                                                StatusCarroEnum
                                                    .RESERVADO
                                                    .status;
                                        final hasImages =
                                            car.imagens.isNotEmpty;
                                        final imageName = hasImages
                                            ? car.imagens.first.imagem
                                            : null;
                                        Widget imageWidget;
                                        if (imageName != null &&
                                            imageName.isNotEmpty) {
                                          imageWidget = SmartNetworkImage(
                                            hasFilterGrey: isReserved,
                                            imagePath: imageName,
                                            baseUrl:
                                                urlFilesController.currentUrl,
                                            fit: BoxFit.cover,
                                            errorWidget: (context, url, error) {
                                              if (!urlFilesController
                                                  .isUsingFallback) {
                                                WidgetsBinding.instance
                                                    .addPostFrameCallback((_) {
                                                      urlFilesController
                                                          .tryFallbackUrl();
                                                    });
                                                return const Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                );
                                              }
                                              return Center(
                                                child: IconLargeDark(
                                                  icon: IconConstant
                                                      .directionsCar,
                                                  height: SizeToken.xxl,
                                                ),
                                              );
                                            },
                                          );
                                        } else {
                                          imageWidget = Center(
                                            child: IconLargeDark(
                                              icon: IconConstant.directionsCar,
                                              height: SizeToken.xxl,
                                            ),
                                          );
                                        }

                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            right: SizeToken.sm,
                                          ),
                                          child: CarItemVertical(
                                            hasFixedWidth: true,
                                            iconLabelTop: IconConstant.bolt,
                                            image: imageWidget,
                                            title:
                                                '${car.marca ?? ''} ${car.modelo ?? ''} ${car.ano ?? ''}',
                                            subtitle:
                                                TextConstant.subtitleCarItemVertical(
                                                  car.tipoCombustivel,
                                                  car.tipoCaixa,
                                                ),
                                            labelTop:
                                                car.entregaImediata != null
                                                ? car.entregaImediata == true
                                                      ? TextConstant
                                                            .immediateDelivery
                                                      : null
                                                : null,
                                            price: car.valorAluguer != null
                                                ? TextConstant.monetaryValue(
                                                    car.valorAluguer!,
                                                  )
                                                : TextConstant.monetaryValue(
                                                    0.00,
                                                  ),
                                            labelBottom: isReserved
                                                ? LabelTextNeutral(
                                                    text: TextConstant.reserved,
                                                  )
                                                : LabelTextSuccess(
                                                    text:
                                                        TextConstant.available,
                                                  ),
                                            onTap: () => Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    CarroDetailWidget(
                                                      reservaAtiva:
                                                          widget.reservaAtiva,
                                                      id: car.id,
                                                      data: car,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  }(),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
