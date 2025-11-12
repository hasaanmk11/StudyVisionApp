import 'dart:io';

import 'package:flutter/material.dart';

class UploadImage extends StatelessWidget {
  final String imageUrl;

  const UploadImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: imageUrl.startsWith('/')
          ? Image.file(
              File(imageUrl),
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            )
          : Image.network(
              imageUrl,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
    );
  }
}
