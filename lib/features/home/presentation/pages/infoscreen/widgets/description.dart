import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DescriptionField extends StatelessWidget {
  final ValueNotifier<String> descriptionNotifier;
  const DescriptionField({super.key, required this.descriptionNotifier});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Description",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 5),
        ValueListenableBuilder<String>(
          valueListenable: descriptionNotifier,
          builder: (context, value, _) => TextField(
            maxLines: 4,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey.shade900,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              hintText: "Write something about yourself",
              hintStyle: TextStyle(color: Colors.grey.shade400),
            ),
            onChanged: (val) => descriptionNotifier.value = val,
          ),
        ),
      ],
    );
  }
}
