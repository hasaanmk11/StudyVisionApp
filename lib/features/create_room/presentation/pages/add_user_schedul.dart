import 'dart:developer';
import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/widgets/app_bar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class SearchUsersScreen extends StatefulWidget {
  final String roomId;

  const SearchUsersScreen({super.key, required this.roomId});

  @override
  State<SearchUsersScreen> createState() => _SearchUsersScreenState();
}

class _SearchUsersScreenState extends State<SearchUsersScreen> {
  final ValueNotifier<List<Map<String, dynamic>>> usersNotifier =
      ValueNotifier([]);
  final ValueNotifier<List<Map<String, dynamic>>> selectedUsersNotifier =
      ValueNotifier([]);

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getUsers();
  }

  Future<void> getUsers([String? keyword]) async {
    try {
      final querySnapshot = await FireStore.fireStore.collection("users").get();

      final filteredUsers = querySnapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return data;
      }).where((data) {
        return keyword == null ||
            keyword.isEmpty ||
            (data["name"] ?? "")
                .toString()
                .toLowerCase()
                .contains(keyword.toLowerCase());
      }).toList();

      usersNotifier.value = filteredUsers;
      log("Users fetched: $filteredUsers");
    } catch (e) {
      log("Error fetching users: $e");
    }
  }

  void addUser(Map<String, dynamic> user) {
    if (!selectedUsersNotifier.value.any((u) => u['id'] == user['id'])) {
      selectedUsersNotifier.value = [
        ...selectedUsersNotifier.value,
        user,
      ];
    }
  }

  void removeUser(Map<String, dynamic> user) {
    selectedUsersNotifier.value = selectedUsersNotifier.value
        .where((u) => u['id'] != user['id'])
        .toList();
  }

  Future<void> scheduleParticipants() async {
    try {
      final selectedUsers = selectedUsersNotifier.value;

      if (selectedUsers.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select at least one user")),
        );
        return;
      }

      final userIds = selectedUsers.map((e) => e['id']).toList();

      await FirebaseFirestore.instance
          .collection('rooms')
          .doc(widget.roomId)
          .update({
        'scheduledParticipants': FieldValue.arrayUnion(userIds),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Participants scheduled successfully")),
      );

      Navigator.pop(context);
    } catch (e) {
      log("Error scheduling participants: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error scheduling: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainScreensColor,
      appBar: buildAppBar(context, "Search Users"),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF2B2B40),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: searchController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Search users...",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.white),
                  border: InputBorder.none,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () {
                      searchController.clear();
                      getUsers();
                    },
                  ),
                ),
                onChanged: (value) => getUsers(value),
              ),
            ),

            const SizedBox(height: 16),

            ValueListenableBuilder<List<Map<String, dynamic>>>(
              valueListenable: selectedUsersNotifier,
              builder: (context, selectedUsers, _) {
                if (selectedUsers.isEmpty) return const SizedBox();
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2B2B40),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: selectedUsers.map((user) {
                      return Chip(
                        label: Text(
                          user['name'] ?? 'Unknown',
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.deepPurple,
                        deleteIconColor: Colors.white,
                        onDeleted: () => removeUser(user),
                      );
                    }).toList(),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                valueListenable: usersNotifier,
                builder: (context, users, _) {
                  if (users.isEmpty) {
                    return const Center(
                      child: Text(
                        "No users found",
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      final user = users[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2B2B40),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundImage: user['imageUrl'] != null &&
                                      user['imageUrl'].toString().isNotEmpty
                                  ? NetworkImage(user['imageUrl'])
                                  : const AssetImage(
                                          'assets/images/default_avatar.png')
                                      as ImageProvider,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                user['name'] ?? 'Unknown User',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.person_add,
                                  color: Colors.white),
                              onPressed: () {
                                addUser(user);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        "${user['name'] ?? 'User'} added!"),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // 🕒 Schedule Button
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: scheduleParticipants,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                "Schedule",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    usersNotifier.dispose();
    selectedUsersNotifier.dispose();
    searchController.dispose();
    super.dispose();
  }
}
