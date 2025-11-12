import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'last_message_state.dart';

class LastMessageCubit extends Cubit<LastMessageState> {
  LastMessageCubit() : super(LastMessageInitial());

  final Map<String, String> _lastMessages = {};

  Future<void> getLastUserMessage(String userId) async {
    try {
      final currentUserId = GetCurrentUserId.currentUserId;

      final sentMessages = await FireStore.fireStore
          .collection("users")
          .doc(currentUserId)
          .collection("message")
          .doc(userId)
          .collection("chats")
          .orderBy('time', descending: true)
          .limit(1)
          .get();

      final receivedMessages = await FireStore.fireStore
          .collection("users")
          .doc(userId)
          .collection("message")
          .doc(currentUserId)
          .collection("chats")
          .orderBy('time', descending: true)
          .limit(1)
          .get();

      final allMessages = [...sentMessages.docs, ...receivedMessages.docs];

      if (allMessages.isNotEmpty) {
        allMessages.sort((a, b) {
          final aTime = (a.data()['time'] as Timestamp).toDate();
          final bTime = (b.data()['time'] as Timestamp).toDate();
          return bTime.compareTo(aTime);
        });

        final latestMessage = allMessages.first.data();
        _lastMessages[userId] = latestMessage["message"] ?? "";
      } else {
        _lastMessages[userId] = "";
      }

      emit(LastMessageLoaded(Map<String, String>.from(_lastMessages)));
    } catch (e) {
      print("🔥 Error fetching last message for $userId: $e");
    }
  }
}
