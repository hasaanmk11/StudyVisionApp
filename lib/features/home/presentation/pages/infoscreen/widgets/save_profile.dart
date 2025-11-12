import 'package:app/core/constants/app_base_text_style.dart';
import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class SaveProfileButton extends StatelessWidget {
  final VoidCallback onTap;
  const SaveProfileButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          gradient: AppColors.commenButtonGradient,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            "Confirm",
            style: AppBaseTextStyle.customHeadlineStyle.copyWith(fontSize: 15),
          ),
        ),
      ),
    );
  }
}
