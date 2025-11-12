import 'package:flutter/material.dart';

class GroupImage extends StatelessWidget {
  final String imagePath;
  final String name;
  const GroupImage({super.key, required this.imagePath, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF2B2B40),
        image: imagePath.isNotEmpty
            ? DecorationImage(
                image: NetworkImage(imagePath),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: imagePath.isEmpty
          ? Center(
              child: Text(
                name.trim().substring(0, 1).toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                ),
              ),
            )
          : null,
    );
  }
}
