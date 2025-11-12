import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

Widget buildParticipantsCard(int count,  ValueNotifier<int> selectedParticipants) {
  return Container(
    height: 50,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: const Color(0xFF2B2B40),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Number of Participants: $count",
          style: const TextStyle(
              color: AppColors.grey, fontWeight: FontWeight.bold, fontSize: 12),
        ),
        DropdownButton<int>(
          value: count,
          dropdownColor: const Color(0xFF2B2B40),
          style: const TextStyle(color: Colors.white),
          underline: const SizedBox(),
          items: List.generate(20, (index) => index + 2)
              .map((number) => DropdownMenuItem(
                  value: number, child: Text(number.toString())))
              .toList(),
          onChanged: (value) {
            if (value != null) selectedParticipants.value = value;
          },
        ),
      ],
    ),
  );
}
