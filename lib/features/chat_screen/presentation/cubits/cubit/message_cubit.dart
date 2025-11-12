import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'message_state.dart';

class MessageCubit extends Cubit<MessageState> {
  MessageCubit() : super(MessageInitial());

  
  Future<void> deleteMessage(String receiverId, String docId) async {
    emit(MessageLoading());
    try {
      final currentUserId = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance
          .collection("users")
          .doc(receiverId)
          .collection("message")
          .doc(currentUserId)
          .collection("chats")
          .doc(docId)
          .delete();

      emit(MessageDeleted(docId));
    } catch (e) {
      emit(MessageError(e.toString()));
    }
  }

  /// Edit/Update a message
  Future<void> updateMessage(
      String receiverId, String docId, String newText) async {
    emit(MessageLoading());
    try {
      final currentUserId = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance
          .collection("users")
          .doc(receiverId)
          .collection("message")
          .doc(currentUserId)
          .collection("chats")
          .doc(docId)
          .update({
        'message': newText,
      });

      emit(MessageUpdated(docId, newText));
    } catch (e) {
      emit(MessageError(e.toString()));
    }
  }
}
