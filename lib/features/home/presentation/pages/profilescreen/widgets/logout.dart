import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/home/presentation/pages/profilescreen/profile_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

Future<void> showLogoutDialog(BuildContext context) async {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: AppColors.mainScreensColor,
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.of(context).pushNamedAndRemoveUntil(
                "/login", // or "/splash"
                (route) => false,
              );
            },
            child: Text(
              "Logout",
              style: ProfileScreen.customHeadlineStyle.copyWith(
                color: Colors.red,
                fontSize: 12,
              ),
            ),
          ),
        ],
      );
    },
  );
}
