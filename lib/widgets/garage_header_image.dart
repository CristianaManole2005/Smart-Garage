
import 'package:flutter/material.dart';

class GarageHeaderImage extends StatelessWidget {
  const GarageHeaderImage({
    super.key,
    required this.assetPath,
    required this.aspectRatio,
  });

  final String assetPath;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Image.asset(
        assetPath,
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
      ),
    );
  }
}
