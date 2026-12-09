import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gestop/app/core/utils/constants/banners/banner_constant.dart';
import 'package:gestop/app/features/home/presentation/controller/banner/home_banner_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:uikit/uikit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class CarouselSliderHomeWidget extends StatelessWidget {
  CarouselSliderHomeWidget({super.key});

  final homeBannerController = Injector.get<HomeBannerController>();

  Color _getBackgroundColor(int index) {
    return index.isEven ? ColorToken.primaryDark : ColorToken.info;
  }

  Future<void> _handleBannerTap(BuildContext context, int index) async {
    switch (index) {
      case 0:
        context.push('/car');
        break;
      case 1:
        const String urlOriginal =
            'https://wa.me/+351927301244?text=Olá, Oficina Gestop!\n\nEu gostaria de falar sobre alguns assuntos. Você poderia me ajudar?';
        if (Platform.isIOS) {
          final Uri iosUri = Uri.parse(Uri.encodeFull(urlOriginal));
          await launchUrl(iosUri, mode: LaunchMode.externalApplication);
        } else {
          await launchUrlString(urlOriginal);
        }
        break;
      case 2:
        const String urlOriginal =
            'https://wa.me/+351934647747?text=Olá, Cartão Frota Gestop!\n\nEu gostaria de falar sobre alguns assuntos. Você poderia me ajudar?';
        if (Platform.isIOS) {
          final Uri iosUri = Uri.parse(Uri.encodeFull(urlOriginal));
          await launchUrl(iosUri, mode: LaunchMode.externalApplication);
        } else {
          await launchUrlString(urlOriginal);
        }
        break;
      case 3:
        const String urlOriginal =
            'https://wa.me/+351968264009?text=Olá, Contabilista Gestop!\n\nEu gostaria de falar sobre alguns assuntos. Você poderia me ajudar?';
        if (Platform.isIOS) {
          final Uri iosUri = Uri.parse(Uri.encodeFull(urlOriginal));
          await launchUrl(iosUri, mode: LaunchMode.externalApplication);
        } else {
          await launchUrlString(urlOriginal);
        }
        break;
      default:
        context.push('/car');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        final currentIndex = homeBannerController.currentIndex;

        return Stack(
          children: [
            GestureDetector(
              onTap: () async => await _handleBannerTap(context, currentIndex),
              child: CarouselBanner(
                color: _getBackgroundColor(currentIndex),
                listImages: BannerConstant.bannerCarroHomeList,
                currentIndex: currentIndex,
                carouselController: homeBannerController.carouselController,
                callbackFunction: (index, reason) {
                  homeBannerController.setCurrentIndex(index);
                },
              ),
            ),
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: BannerConstant.bannerCarroHomeList
                    .asMap()
                    .entries
                    .map((entry) {
                      final int index = entry.key;
                      final bool isSelected = currentIndex == index;
                      return InkWell(
                        onTap: () {
                          homeBannerController.setCurrentIndex(index);

                          if (homeBannerController.carouselController.ready) {
                            homeBannerController.carouselController
                                .animateToPage(
                                  index,
                                  duration: const Duration(milliseconds: 400),
                                  curve: Curves.easeInOut,
                                );
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(SizeToken.xxs),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: isSelected ? SizeToken.md : SizeToken.xs,
                            height: SizeToken.xs,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                SizeToken.xxs,
                              ),
                              color: isSelected
                                  ? ColorToken.light
                                  : ColorToken.transparent,
                              border: Border.all(
                                color: ColorToken.light,
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      );
                    })
                    .toList(),
              ),
            ),
          ],
        );
      },
    );
  }
}
