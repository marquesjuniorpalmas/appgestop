// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class SmartNetworkImage extends StatefulWidget {
  final String imagePath;
  final BoxFit fit;
  final Widget Function(BuildContext, String, Object)? errorWidget;
  final String? baseUrl;
  final String? fallbackBaseUrl;
  final bool hasFilterGrey;
  final BorderRadius? borderRadius;
  final Border? border;

  const SmartNetworkImage({
    super.key,
    required this.imagePath,
    this.fit = BoxFit.cover,
    this.errorWidget,
    this.baseUrl,
    this.fallbackBaseUrl,
    this.hasFilterGrey = false,
    this.borderRadius,
    this.border,
  });

  @override
  State<SmartNetworkImage> createState() => _SmartNetworkImageState();
}

class _SmartNetworkImageState extends State<SmartNetworkImage> {
  bool _usingFallback = false;
  bool _fallbackScheduled = false;

  @override
  void didUpdateWidget(covariant SmartNetworkImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imagePath != widget.imagePath ||
        oldWidget.baseUrl != widget.baseUrl ||
        oldWidget.fallbackBaseUrl != widget.fallbackBaseUrl) {
      _usingFallback = false;
      _fallbackScheduled = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final baseUrl = _usingFallback
        ? widget.fallbackBaseUrl
        : widget.baseUrl;
    final fullUrl = "${baseUrl ?? ''}/${widget.imagePath}";
    final fallbackUrl = "${widget.fallbackBaseUrl ?? ''}/${widget.imagePath}";

    Widget imageWidget = CachedNetworkImage(
      imageUrl: fullUrl,
      key: ValueKey(fullUrl),
      fit: widget.fit,
      placeholder: (context, url) =>
          const Center(child: CircularProgressIndicator()),
      errorWidget: (context, url, error) {
        if (!_usingFallback &&
            widget.fallbackBaseUrl != null &&
            fallbackUrl != fullUrl) {
          if (!_fallbackScheduled) {
            _fallbackScheduled = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  _usingFallback = true;
                  _fallbackScheduled = false;
                });
              }
            });
          }
          return const Center(child: CircularProgressIndicator());
        }
        return widget.errorWidget?.call(context, url, error) ??
            const SizedBox.shrink();
      },
    );

    if (widget.hasFilterGrey) {
      imageWidget = ColorFiltered(
        colorFilter:
            const ColorFilter.mode(ColorToken.light, BlendMode.color),
        child: imageWidget,
      );
    }

    if (widget.borderRadius != null || widget.border != null) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: widget.borderRadius,
          border: widget.border,
        ),
        child: ClipRRect(
          borderRadius: widget.borderRadius ?? BorderRadius.zero,
          child: imageWidget,
        ),
      );
    }

    return imageWidget;
  }
}