// widgets/custom_image.dart
import 'package:flutter/material.dart';

class CustomImage extends StatelessWidget {
  final String image;
  final double width;
  final double height;
  final BoxFit fit;
  final bool isNetwork;

  const CustomImage({
    super.key,
    required this.image,
    this.width = double.infinity,
    this.height = double.infinity,
    this.fit = BoxFit.cover,
    this.isNetwork = false,
  });

  @override
  Widget build(BuildContext context) {
    return Image(
      image: isNetwork
          ? NetworkImage(image)
          : AssetImage(image) as ImageProvider,
      width: width,
      height: height,
      fit: fit,
    );
  }
}
