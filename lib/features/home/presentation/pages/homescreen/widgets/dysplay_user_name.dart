// ignore: must_be_immutable
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DysplayuserName extends StatelessWidget {
  String name;
  DysplayuserName({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Welcome back, ${name}!",
      style: GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
