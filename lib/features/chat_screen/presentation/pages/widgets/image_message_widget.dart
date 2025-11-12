import 'package:flutter/material.dart';

class ImageMessageWidget extends StatelessWidget {
  final String imageUrl;
  const ImageMessageWidget({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        imageUrl,
        width: 180,
        height: 180,
        fit: BoxFit.cover,
      ),
    );
  }
}
