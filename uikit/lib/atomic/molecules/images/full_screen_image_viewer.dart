// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class FullScreenImageViewer extends StatefulWidget {
  final List<String> images;
  final String? baseUrl;
  final int initialIndex;
  final String iconBack;
  final Widget Function(BuildContext, String, Object)? errorWidget;

  const FullScreenImageViewer({
    super.key,
    required this.images,
    this.baseUrl,
    this.initialIndex = 0,
    required this.iconBack,
    this.errorWidget,
  });

  @override
  State<FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<FullScreenImageViewer> {
  late final PageController _pageController;
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: widget.images.length,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final img = widget.images[index];
              final fullUrl =
                  img.isNotEmpty ? "${widget.baseUrl ?? ''}/$img" : '';

              return InteractiveViewer(
                minScale: 1.0,
                maxScale: 4.0,
                child: Center(
                  child: CachedNetworkImage(
                      imageUrl: fullUrl,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => const Center(
                            child:
                                CircularProgressIndicator(color: Colors.white),
                          ),
                      errorWidget: widget.errorWidget),
                ),
              );
            },
          ),
          Positioned(
            top: SizeToken.xl3,
            left: SizeToken.md,
            child: IconButtonLargeLight(
              onTap: () => Navigator.pop(context),
              icon: widget.iconBack,
              backgroundColor: ColorToken.semiDark.withValues(alpha: 0.3),
            ),
          ),
          if (widget.images.length > 1)
            Positioned(
              bottom: SizeToken.xl,
              left: 0,
              right: 0,
              child: Center(
                child: TextLabelL4Light(
                  text: '${currentIndex + 1} / ${widget.images.length}',
                ),
              ),
            ),
        ],
      ),
    );
  }
}
