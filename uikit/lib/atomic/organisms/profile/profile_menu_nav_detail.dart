// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:uikit/uikit.dart';

class ProfileMenuNavDetail extends StatelessWidget {
  final String? name;
  final String? image;
  final double? size;
  final bool isLoading;

  final void Function()? onTap;
  const ProfileMenuNavDetail({
    super.key,
    required this.name,
    this.image,
    this.size,
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ClipOval(
        child: image != null
            ? Image.network(
                image!,
                width: size ?? SizeToken.xl3,
                height: size ?? SizeToken.xl3,
              )
            : Container(
                width: size ?? SizeToken.xl3,
                height: size ?? SizeToken.xl3,
                color: ColorToken.neutral.withValues(alpha: 0.3),
                alignment: Alignment.center,
                child: isLoading
                    ? const CircularProgressIndicator(
                      padding: EdgeInsets.all(SizeToken.md),
                      color: ColorToken.light,
                    )
                    : TextLabelL1Light(
                        text: (name?.isNotEmpty == true)
                            ? name![0].toUpperCase()
                            : '?',
                      ),
              ),
      ),
    );
  }
}
