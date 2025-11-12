import 'dart:io';

import 'package:app/core/constants/app_base_text_style.dart';
import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ProfileImagePicker extends StatelessWidget {
  final ValueNotifier<File?> imageNotifier;
  final VoidCallback onTap;
  const ProfileImagePicker({
    super.key,
    required this.imageNotifier,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.greyColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ValueListenableBuilder<File?>(
        valueListenable: imageNotifier,
        builder: (context, image, _) => Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: image != null
                  ? FileImage(image)
                  : const NetworkImage('https://i.pravatar.cc/150')
                      as ImageProvider,
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: onTap,
              child: Container(
                width: 100,
                height: 30,
                decoration: BoxDecoration(
                  gradient: AppColors.commenButtonGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    "Upload",
                    style: AppBaseTextStyle.customHeadlineStyle.copyWith(
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
