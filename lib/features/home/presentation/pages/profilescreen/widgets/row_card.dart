import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/home/presentation/pages/profilescreen/profile_screen.dart';
import 'package:flutter/material.dart';

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({super.key, required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.grey, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: ProfileScreen.customCaptionStyle.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(value, style: ProfileScreen.customBodyStyle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
