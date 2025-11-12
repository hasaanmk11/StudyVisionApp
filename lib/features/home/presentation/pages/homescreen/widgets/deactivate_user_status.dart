import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void showDeactivatedDialog(BuildContext context) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Colors.red.shade900,
        title: const Text(
          "Account Deactivated",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          "Your account has been deactivated by the admin. "
          "Please contact support for reactivation.",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              SystemNavigator.pop();
            },
            child: const Text(
              "OK",
              style: TextStyle(color: Colors.white),
            ),
          ),
          InkWell(
              onTap: () => showFeedback(context), child: const Text("Feedback"))
        ],
      );
    },
  );
}

void showFeedback(BuildContext context) {
  final TextEditingController feedbackController = TextEditingController();
  bool showFeedback = false;

  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: Colors.red.shade900,
            title: const Text(
              "Account Deactivated",
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Your account has been deactivated by the admin. "
                  "Please contact support for reactivation.",
                  style: TextStyle(color: Colors.white70),
                ),
                if (showFeedback) ...[
                  const SizedBox(height: 16),
                  TextField(
                    controller: feedbackController,
                    maxLines: 3,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Enter your feedback...",
                      hintStyle: const TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.red.shade800,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                    ),
                    onPressed: () async {
                      final feedback = feedbackController.text.trim();
                      if (feedback.isNotEmpty) {
                        debugPrint("📩 Feedback sent: $feedback");
                        await FireStore.fireStore
                            .collection("users")
                            .doc(GetCurrentUserId.currentUserId)
                            .collection("deactivated_users_feedback")
                            .add({"feed_back": feedbackController.text});
                        Navigator.of(context).pop();
                      }
                    },
                    child: const Text(
                      "Send Feedback",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ]
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  SystemNavigator.pop(); // Exit app
                },
                child: const Text(
                  "OK",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              InkWell(
                onTap: () {
                  setState(() => showFeedback = !showFeedback);
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Text(
                    "Feedback",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
