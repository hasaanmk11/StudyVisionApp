import 'package:flutter/material.dart';

Widget buildToolToggleCard({
  required Color iconColorBg,
  required IconData icon,
  required String title,
  required String description,
  required ValueNotifier<bool> valueNotifier,
  Function(bool)? onChanged,
}) {
  return ValueListenableBuilder<bool>(
    valueListenable: valueNotifier,
    builder: (context, isEnabled, _) {
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF2B2B40),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColorBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14)),
                  Text(description,
                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Switch(
              value: isEnabled,
              onChanged: (newValue) {
                if (onChanged != null) {
                  onChanged(newValue);
                } else {
                  valueNotifier.value = newValue;
                }
              },
              activeThumbColor: iconColorBg,
              inactiveThumbColor: Colors.grey.shade600,
              inactiveTrackColor: Colors.grey.shade800,
            ),
          ],
        ),
      );
    },
  );
}
