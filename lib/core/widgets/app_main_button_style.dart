import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppMainButtonStyle extends StatelessWidget {
  AppMainButtonStyle({
    super.key,
    required this.customButtonStyle,
    required this.text,
    this.icon,
    this.icons,  
  });

  final TextStyle customButtonStyle;
  final String text;
  final Icon? icon;
  final Icon? icons;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 12,
      ),
      decoration: BoxDecoration(
        gradient: AppColors.commenButtonGradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icons?.icon,
            size: 20,
            color: AppColors.customTextLight,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: customButtonStyle,
          ),
        ],
      ),
    );
  }
}
