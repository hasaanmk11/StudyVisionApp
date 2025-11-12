import 'package:app/core/constants/app_text_style_bold.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget actionButton(IconData icon, String label, Color cr) {
  return Column(
    children: [
      Container(
        decoration: BoxDecoration(
          color: cr,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(16),
        child: Icon(icon, color: Colors.white),
      ),
      const SizedBox(height: 6),
      Text(
        label,
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontStyleWigth.bold,
        ),
      ),
    ],
  );
}
