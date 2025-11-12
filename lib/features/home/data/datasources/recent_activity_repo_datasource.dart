import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/chat_screen/data/model/user_message_model.dart';

abstract class RecentMessagesRemoteDataSource {
  Stream<List<UserMessageModel>> fetchRecentMessages(String currentUserId);
}

class RecentMessagesRemoteDataSourceImpl
    implements RecentMessagesRemoteDataSource {
  @override
  Stream<List<UserMessageModel>> fetchRecentMessages(String currentUserId) {
    log("🔍 Listening to recent messages for userId: $currentUserId");

    return FirebaseFirestore.instance
        .collectionGroup('chats')
        .where('receiverId', isEqualTo: currentUserId)
        .where('isRead', isEqualTo: false)
        .orderBy('time', descending: true)
        .snapshots()
        .map((snapshot) {
      final messages = snapshot.docs
          .map((doc) {
            try {
              return UserMessageModel.fromMap(doc.data(), docId: doc.id);
            } catch (e) {
              log("❌ Failed to parse message: $e");
              return null;
            }
          })
          .whereType<UserMessageModel>()
          .toList();

      log("📨 Total messages parsed: ${messages.length}");
      return messages;
    }).handleError((e) {
      log("❌ Firestore snapshot error: $e");
    });
  }
}
