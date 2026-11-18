// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class SmartNetworkImage extends StatelessWidget {
  final String imagePath;
  final BoxFit fit;
  final Widget Function(BuildContext, String, Object)? errorWidget;
  final String? baseUrl;
  final bool hasFilterGrey;
  final BorderRadius? borderRadius; 
  final Border? border;            

  const SmartNetworkImage({
    super.key,
    required this.imagePath,
    this.fit = BoxFit.cover,
    this.errorWidget,
    this.baseUrl,
    this.hasFilterGrey = false,
    this.borderRadius,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final fullUrl = "${baseUrl ?? ''}/$imagePath";

    Widget imageWidget = CachedNetworkImage(
      imageUrl: fullUrl,
      key: ValueKey(fullUrl),
      fit: fit,
      placeholder: (context, url) =>
          const Center(child: CircularProgressIndicator()),
      errorWidget: errorWidget,
    );

    if (hasFilterGrey) {
      imageWidget = ColorFiltered(
        colorFilter:
            const ColorFilter.mode(ColorToken.light, BlendMode.color),
        child: imageWidget,
      );
    }

    if (borderRadius != null || border != null) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          border: border,
        ),
        child: ClipRRect(
          borderRadius: borderRadius ?? BorderRadius.zero,
          child: imageWidget,
        ),
      );
    }

    return imageWidget;
  }
}