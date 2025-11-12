import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/home/presentation/pages/profilescreen/profile_screen.dart';
import 'package:flutter/material.dart';

class SettingRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget? trailing; // make it optional
  final VoidCallback onTap;

  const SettingRow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.profileIconsColor, size: 20),
                const SizedBox(width: 12),
                Text(label,
                    style:
                        ProfileScreen.customBodyStyle.copyWith(fontSize: 12)),
              ],
            ),
            trailing ??
                const Icon(Icons.chevron_right,
                    color: AppColors.profileIconsColor, size: 20),
          ],
        ),
      ),
    );
  }
}
