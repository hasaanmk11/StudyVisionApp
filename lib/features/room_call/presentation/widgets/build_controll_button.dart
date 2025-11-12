import 'package:flutter/material.dart';

Widget buildControlButton(
        {required VoidCallback onPressed,
        required IconData icon,
        required bool active}) =>
    RawMaterialButton(
      onPressed: onPressed,
      shape: const CircleBorder(),
      fillColor: active ? Colors.white : Colors.red,
      padding: const EdgeInsets.all(12),
      child: Icon(icon, color: active ? Colors.blue : Colors.white),
    );
