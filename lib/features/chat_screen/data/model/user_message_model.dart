import 'package:cloud_firestore/cloud_firestore.dart';

class UserMessageModel {
  final String? docId;
  final String message;
  final DateTime time;
  final int like;
  final String senderId;
  final String receiverId;
  final String image;
  final bool isRead;
  final String name;
  String? lastseen;

  UserMessageModel({
    this.docId,
    required this.message,
    required this.time,
    required this.like,
    required this.senderId,
    required this.name,
    required this.receiverId,
    required this.image,
    this.isRead = false,
    this.lastseen,
  });

  factory UserMessageModel.fromMap(Map<String, dynamic> data, {String? docId}) {
    return UserMessageModel(
      docId: docId,
      message: data['message'] ?? '',
      time: () {
        final t = data['time'];
        if (t is Timestamp) return t.toDate();
        if (t is String) return DateTime.tryParse(t) ?? DateTime.now();
        return DateTime.now();
      }(),
      like: data['like'] ?? 0,
      senderId: data['senderId'] ?? '',
      receiverId: data['receiverId'] ?? '',
      isRead: data['isRead'] ?? false,
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      lastseen: data['lastSeen'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'time': Timestamp.fromDate(time),
      'like': like,
      'senderId': senderId,
      'receiverId': receiverId,
      'isRead': isRead,
      'name': name,
      'image': image,
    };
  }
}
