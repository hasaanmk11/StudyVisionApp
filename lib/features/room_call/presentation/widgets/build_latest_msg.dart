import 'package:app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

Widget buildLatestMessagePreview({required latestMsg}) {
    return ValueListenableBuilder<String>(
      valueListenable: latestMsg,
      builder: (context, value, child) {
        if (value.isEmpty) return const SizedBox.shrink();
        return Positioned(
          bottom: 150,
          right: 0,
          child: Container(
            width: 180,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.whiteColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        );
      },
    );
  }
