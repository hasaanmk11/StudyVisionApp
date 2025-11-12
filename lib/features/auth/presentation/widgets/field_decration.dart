import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

InputDecoration fieldDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: AppColors.textFieldcolor,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
  );
}
