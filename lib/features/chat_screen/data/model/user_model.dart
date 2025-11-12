import 'package:cloud_firestore/cloud_firestore.dart';

class UserChatModel {
  final String id;
  final String name;
  final String email;
  final String gender;
  final String description;
  final String imageUrl;
  final DateTime createdAt;
  final bool isOnline;

  String? lastseen;
  UserChatModel({
    required this.id,
    required this.name,
    required this.email,
    required this.gender,
    required this.description,
    required this.imageUrl,
    required this.createdAt,
    required this.isOnline,
    this.lastseen,
  });

  factory UserChatModel.fromMap(Map<String, dynamic> data) {
    DateTime? lastSeenDate;

    if (data['lastSeen'] != null) {
      if (data['lastSeen'] is Timestamp) {
        lastSeenDate = (data['lastSeen'] as Timestamp).toDate();
      } else if (data['lastSeen'] is String) {
        lastSeenDate = DateTime.tryParse(data['lastSeen']);
      }
    }

    return UserChatModel(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      gender: data['gender'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      createdAt: (data['createdAt'] is Timestamp)
          ? (data['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
      isOnline: data['isOnline'] ?? false,
      lastseen: lastSeenDate?.toIso8601String(),
    );
  }
}
