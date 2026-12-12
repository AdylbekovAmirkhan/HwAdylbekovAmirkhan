import 'package:flutter/material.dart';

class NewsImageWidget extends StatelessWidget {
  const NewsImageWidget({
    super.key,
    required this.imageUrl,
    this.height = 180,
    this.width = double.infinity,
    this.borderRadius = 12,
  });

  final String imageUrl;
  final double height;
  final double width;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: imageUrl.isEmpty
          ? Container(
              height: height,
              width: width,
              color: const Color(0xFFF3F4F6),
              alignment: Alignment.center,
              child: const Icon(
                Icons.image_outlined,
                size: 36,
                color: Colors.grey,
              ),
            )
          : Image.network(
              imageUrl,
              height: height,
              width: width,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: height,
                  width: width,
                  color: const Color(0xFFF3F4F6),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.broken_image_outlined,
                    size: 36,
                    color: Colors.grey,
                  ),
                );
              },
            ),
    );
  }
}
