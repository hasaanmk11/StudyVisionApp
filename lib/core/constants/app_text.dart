import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle extends StatelessWidget {
  final double fontSize;
  const AppTextStyle({super.key, this.fontSize = 20});

  @override
  Widget build(BuildContext context) {
    return Text(
      "StudyVision",
      style: GoogleFonts.pacifico(
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }
}
