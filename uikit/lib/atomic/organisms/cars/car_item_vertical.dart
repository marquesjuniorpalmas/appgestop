import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class CarItemVertical extends StatelessWidget {
  final String image;
  final String description;
  final String? labelTop;
  final Widget labelBottom;
  final String price;
  final void Function()? onTap;
  const CarItemVertical({
    super.key,
    required this.image,
    required this.description,
    required this.labelBottom,
    required this.price,
    this.labelTop,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return InkWell(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.zero,
        bottomRight: Radius.zero,
        topLeft: Radius.circular(SizeToken.sm),
        topRight: Radius.circular(SizeToken.sm),
      ),
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: size.width < 375 ? double.infinity : 175,
          maxHeight: 270,
        ),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.zero,
            bottomRight: Radius.zero,
            topLeft: Radius.circular(SizeToken.sm),
            topRight: Radius.circular(SizeToken.sm),
          ),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(SizeToken.sm),
                  child: Container(
                    color: ColorToken.neutral,
                    height: 203,
                    width: double.infinity,
                    child: Image(
                      image: CachedNetworkImageProvider(
                        image,
                        maxHeight: 400,
                        maxWidth: 400,
                      ),
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) {
                          return child;
                        }
                        return const Center(
                          child: CircularProgressIndicator(
                            color: ColorToken.danger,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                labelTop != null
                    ? Positioned(
                        top: SizeToken.xs,
                        right: SizeToken.xs,
                        child: LabelTextInfo(text: labelTop!)
                      )
                    : const SizedBox.shrink()
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(SizeToken.xxs),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextLabelL5Dark(
                    text: description,
                    maxLines: 2,
                    overflow: true,
                  ),
                  const SizedBox(
                    height: SizeToken.xxs,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: labelBottom
                      ),
                      TextLabelL4Dark(
                        text: price,
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

