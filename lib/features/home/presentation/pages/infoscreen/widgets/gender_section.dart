import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GenderDropdown extends StatelessWidget {
  final ValueNotifier<String> genderNotifier;
  const GenderDropdown({super.key, required this.genderNotifier});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Gender",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 5),
        ValueListenableBuilder<String>(
          valueListenable: genderNotifier,
          builder: (context, gender, _) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.greyColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButton<String>(
              value: gender,
              dropdownColor: Colors.grey.shade900,
              isExpanded: true,
              underline: const SizedBox(),
              style: const TextStyle(color: Colors.white),
              items: [
                'Female',
                'Male',
                'Other',
              ].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
              onChanged: (value) {
                if (value != null) genderNotifier.value = value;
              },
            ),
          ),
        ),
      ],
    );
  }
}
