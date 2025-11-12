import 'package:app/core/firebase/get_users_name.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class JoinRequestsPanel extends StatelessWidget {
  final String roomName;
  final String? currentUserId;

  const JoinRequestsPanel({
    super.key,
    required this.roomName,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection("rooms")
          .doc(roomName)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || !snapshot.data!.exists) {
          return const SizedBox.shrink();
        }

        final data = snapshot.data!.data() as Map<String, dynamic>;
        final String? createdBy = data['createdBy'];
        final List<dynamic> joinRequests = data['joinRequests'] ?? [];

        if (createdBy != currentUserId || joinRequests.isEmpty) {
          return const SizedBox.shrink();
        }

        return Positioned(
          bottom: 120,
          left: 16,
          right: 16,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxHeight: 250,
            ),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white24),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Join Requests",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(color: Colors.white24),
                  Expanded(
                    child: Scrollbar(
                      thumbVisibility: true,
                      child: ListView.builder(
                        itemCount: joinRequests.length,
                        itemBuilder: (context, index) {
                          final userId = joinRequests[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: FutureBuilder<String?>(
                                    future: GetUsersName.getUserName(userId),
                                    builder: (context, nameSnapshot) {
                                      if (nameSnapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        return const Text(
                                          "Loading...",
                                          style: TextStyle(
                                              color: Colors.white54,
                                              fontSize: 14),
                                        );
                                      }
                                      final userName =
                                          nameSnapshot.data ?? "Unknown User";
                                      return Text(
                                        userName,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 14),
                                      );
                                    },
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TextButton(
                                      onPressed: () async {
                                        await FirebaseFirestore.instance
                                            .collection("rooms")
                                            .doc(roomName)
                                            .update({
                                          'participants':
                                              FieldValue.arrayUnion([userId]),
                                          'joinRequests':
                                              FieldValue.arrayRemove([userId]),
                                        });
                                      },
                                      child: const Text(
                                        "Accept",
                                        style: TextStyle(
                                            color: Colors.greenAccent,
                                            fontSize: 13),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () async {
                                        await FirebaseFirestore.instance
                                            .collection("rooms")
                                            .doc(roomName)
                                            .update({
                                          'joinRequests':
                                              FieldValue.arrayRemove([userId]),
                                        });
                                      },
                                      child: const Text(
                                        "Cancel",
                                        style: TextStyle(
                                            color: Colors.redAccent,
                                            fontSize: 13),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
