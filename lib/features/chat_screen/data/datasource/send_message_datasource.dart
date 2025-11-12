import 'package:app/core/firebase/fire_store.dart';
import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class SendMessageDatasource {
  Future<void> sendUserChat(String id, UserMessageModel model);
}

class SendMessageDatasourceImpl implements SendMessageDatasource {
  @override
  Future<void> sendUserChat(String id, UserMessageModel model) async {
    final currentUserId = FirebaseAuth.instance.currentUser!.uid;

    await FireStore.fireStore
        .collection("users")
        .doc(id)
        .collection("message")
        .doc(currentUserId)
        .collection("chats")
        .add(model.toMap());
  }
}
