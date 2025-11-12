import 'package:app/core/constants/app_text.dart';
import 'package:flutter/material.dart';

class AppIcon extends StatelessWidget {
  const AppIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(7),
          child: SizedBox(
            width: 50,
            height: 50,
            child: Image.asset("assets/icons/Appicon.png"),
          ),
        ),
        SizedBox(height: 12),
        AppTextStyle(),
      ],
    );
  }
}
