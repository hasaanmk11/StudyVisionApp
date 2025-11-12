import 'package:flutter/material.dart';

Widget buildInputField(
    String label, String hint, TextEditingController controller) {
  return TextField(
    controller: controller,
    style: const TextStyle(color: Colors.white),
    keyboardType: TextInputType.multiline,
    maxLines: null,
    decoration: InputDecoration(
      filled: true,
      fillColor: const Color(0xFF2B2B40),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelText: label,
      labelStyle: const TextStyle(color: Colors.grey),
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
