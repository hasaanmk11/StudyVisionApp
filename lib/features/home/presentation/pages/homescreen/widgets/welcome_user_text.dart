import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DysplayUserText extends StatelessWidget {
  const DysplayUserText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Welcome back, User!",
      style: GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
