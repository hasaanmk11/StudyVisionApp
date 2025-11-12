import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/home/presentation/pages/profilescreen/profile_screen.dart';
import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;

  const StatCard({super.key, 
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.balckColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: AppColors.profileActivityCardColor,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(value.toString(), style: ProfileScreen.customSubheadStyle),
        Text(label, style: ProfileScreen.customCaptionStyle),
      ],
    );
  }
}
