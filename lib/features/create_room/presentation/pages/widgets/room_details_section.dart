import 'package:app/features/create_room/presentation/pages/widgets/input_section.dart';
import 'package:flutter/material.dart';

class RoomDetailsSection extends StatelessWidget {
  final TextEditingController roomNameController;
  final TextEditingController descriptionController;

   RoomDetailsSection({
    
    required this.roomNameController,
    required this.descriptionController,
  });

  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C2E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          buildInputField(
              "Room Name", "Enter room name...", roomNameController),
          const SizedBox(height: 12),
          buildInputField(
              "Description", "Add description...", descriptionController),
        ],
      ),
    );
  }
}

