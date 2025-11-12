import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/auth/presentation/widgets/pravacy_policy_card.dart';

import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B101B),
      appBar: AppBar(
        title: const Text("Privacy Policy"),
        backgroundColor: const Color(0xFF0B101B),
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                PolicyCard(
                  title: "Account Data",
                  description:
                      "We collect basic details such as your name, email, profile picture, and description. "
                      "This information is used to create and personalize your account.",
                ),
                PolicyCard(
                  title: "Login & Authentication",
                  description:
                      "You can sign up using email/password or Google account. "
                      "We never store your password.",
                ),
                PolicyCard(
                  title: "Rooms & Activities",
                  description:
                      "When you create or join a study room, your name and activity may be visible to others in that room. "
                      "Trending rooms and recent activities may appear on the home screen.",
                ),
                PolicyCard(
                  title: "Chats & Messages",
                  description:
                      "Your private chats and messages are stored securely and never shared outside the app. "
                      "You control your conversations.",
                ),
                PolicyCard(
                  title: "Video Calls & Drawing Board",
                  description:
                      "The app may request access to your camera and microphone during study calls. "
                      "The shared drawing board is visible only to members in the same call.",
                ),
                PolicyCard(
                  title: "AI Conversations",
                  description:
                      "When chatting with the AI, your messages may be processed by the AI service. "
                      "These chats are private and only visible to you.",
                ),
                PolicyCard(
                  title: "Data Sharing",
                  description: "We do not sell your personal data. "
                      "Information is only shared when necessary, such as showing your name when you join a study room.",
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, "/signup");
                    },
                    child: const Text(
                      "Agree & Continue",
                      style: TextStyle(color: AppColors.whiteColor),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.whiteColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Cancel",
                      style: TextStyle(color: AppColors.whiteColor),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
