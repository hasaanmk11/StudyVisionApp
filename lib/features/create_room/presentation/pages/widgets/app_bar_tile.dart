import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppBarTile extends StatelessWidget {
  const AppBarTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Create Study Room",
      style: TextStyle(
        color: AppColors.whiteColor,
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
    );
  }
}
