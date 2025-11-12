import 'dart:io';

import 'package:app/features/create_room/presentation/cubit/cubit/get_image_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class RoomHeaderSection extends StatelessWidget {
  final TextEditingController roomNameController;
  final ValueNotifier<String> imageNotifier;

  const RoomHeaderSection({
    super.key,
    required this.roomNameController,
    required this.imageNotifier,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: imageNotifier,
      builder: (context, imagePath, _) {
        String roomName = roomNameController.text;
        return Container(
          margin: const EdgeInsets.only(top: 16, bottom: 24),
          padding: const EdgeInsets.all(20),
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C2E),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              InkWell(
                onTap: () => context
                    .read<GetImageCubit>()
                    .pickImage(ImageSource.gallery),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6755DE),
                    borderRadius: BorderRadius.circular(12),
                    image: imagePath.isNotEmpty
                        ? DecorationImage(
                            image: FileImage(File(imagePath)),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: imagePath.isEmpty
                      ? Center(
                          child: Text(
                            roomName.isEmpty
                                ? "ST"
                                : roomName.trim().substring(0, 1).toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                roomName.isEmpty ? "Study Room" : roomName,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const Text(
                "Tap to edit details",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        );
      },
    );
  }
}
