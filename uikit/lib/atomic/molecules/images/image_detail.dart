// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ImageDetail extends StatefulWidget {
  final List<String>? images;
  final String? baseUrl;
  final String iconLeft;
  final String? iconRigth;
  final String? iconDown;
  final void Function(int index)? onImageTap;
  final void Function() onTapIconLeft;
  final void Function()? onTapIconRight;
  final void Function()? onTapIconDown;
  final Widget? widgetDown;
  final Widget? widgetLeft;
  final Widget? widgetRigth;
  final Widget Function(BuildContext, String, Object)? errorWidget;

  const ImageDetail({
    super.key,
    this.images,
    this.baseUrl,
    required this.iconLeft,
    this.iconRigth,
    this.iconDown,
    this.onImageTap,
    required this.onTapIconLeft,
    this.onTapIconRight,
    this.onTapIconDown,
    this.widgetDown,
    this.widgetLeft,
    this.widgetRigth,
    this.errorWidget,
  });

  @override
  State<ImageDetail> createState() => _ImageDetailState();
}

class _ImageDetailState extends State<ImageDetail> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final listImages = widget.images ?? [];

    return Container(
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.width,
        minWidth: double.infinity,
      ),
      child: Stack(
        children: [
          Container(
            color: ColorToken.neutral,
            height: MediaQuery.of(context).size.width,
            child: listImages.isNotEmpty
                ? PageView.builder(
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    controller: _pageController,
                    itemCount: listImages.length,
                    itemBuilder: (context, index) {
                      final img = listImages[index];
                      final fullUrl =
                          img.isNotEmpty ? "${widget.baseUrl ?? ''}/$img" : '';

                      return GestureDetector(
                        onTap: () => widget.onImageTap?.call(index),
                        child: CachedNetworkImage(
                          imageUrl: fullUrl,
                          key: ValueKey(fullUrl),
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: MediaQuery.of(context).size.width,
                          placeholder: (context, url) => const Center(
                            child: CircularProgressIndicator(),
                          ),
                          errorWidget: widget.errorWidget,
                        ),
                      );
                    },
                  )
                : CachedNetworkImage(
                    imageUrl: '',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: MediaQuery.of(context).size.width,
                    errorWidget: widget.errorWidget,
                  ),
          ),
          Positioned(
            top: SizeToken.xxl,
            right: SizeToken.lg,
            left: SizeToken.lg,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                widget.widgetLeft ??
                    IconButtonLargeDark(
                      onTap: widget.onTapIconLeft,
                      icon: widget.iconLeft,
                    ),
                widget.widgetRigth ??
                    (widget.iconRigth != null
                        ? IconButtonLargeDark(
                            onTap: widget.onTapIconRight!,
                            icon: widget.iconRigth!,
                          )
                        : const SizedBox.shrink()),
              ],
            ),
          ),
          Positioned(
            bottom: SizeToken.md,
            right: SizeToken.md,
            child: widget.widgetDown ??
                (widget.iconDown != null
                    ? IconButtonLargeDark(
                        onTap: widget.onTapIconDown!,
                        icon: widget.iconDown!,
                      )
                    : const SizedBox.shrink()),
          ),
          if (listImages.length > 1)
            Positioned(
              bottom: SizeToken.xs,
              left: SizeToken.lg,
              right: SizeToken.lg,
              child: SizedBox(
                height: 45,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: listImages.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: SizeToken.xs),
                  itemBuilder: (context, index) {
                    final img = listImages[index];
                    final fullUrl =
                        img.isNotEmpty ? "${widget.baseUrl ?? ''}/$img" : '';
                    final isSelected = _currentIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _currentIndex = index;
                        });
                        _pageController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(SizeToken.xs),
                          border: Border.all(
                            color:
                                isSelected ? Colors.white : Colors.transparent,
                            width: 2.5,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(SizeToken.xs - 2),
                          child: CachedNetworkImage(
                            imageUrl: fullUrl,
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                Container(color: ColorToken.neutral),
                            errorWidget: (context, url, error) =>
                                Container(color: ColorToken.neutral),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
