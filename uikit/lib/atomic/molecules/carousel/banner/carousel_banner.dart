// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class CarouselBanner extends StatelessWidget {
  final List<String> listImages;
  final double height;
  final int currentIndex;
  final Color color;
  final void Function(int, CarouselPageChangedReason)? callbackFunction;
  final CarouselSliderController carouselController;

  const CarouselBanner({
    super.key,
    required this.listImages,
    this.height = 180,
    required this.currentIndex,
    required this.color,
    this.callbackFunction,
    required this.carouselController,
  });

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      carouselController: carouselController,
      items: listImages.asMap().entries.map((entry) {
        final image = entry.value;

        return AnimatedOpacity(
          duration: const Duration(milliseconds: 1),
          curve: Curves.easeInOut,
          opacity: 1.0,
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(
                  SizeToken.sm), 
              image: DecorationImage(
                
                image: AssetImage(image),
                fit: BoxFit.fitHeight,
              ),
            ),
          ),
        );
      }).toList(),
      options: CarouselOptions(
        height: height,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 10),
        autoPlayAnimationDuration: const Duration(milliseconds: 1),
        viewportFraction: 1.0,
        initialPage: 0,
        enableInfiniteScroll: true,
        reverse: false,
        aspectRatio: 16 / 9,
        autoPlayCurve: Curves.easeInOut,
        enlargeCenterPage: false,
        scrollDirection: Axis.horizontal,
        onPageChanged: callbackFunction,
      ),
    );
  }
}
