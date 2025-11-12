import 'package:app/core/firebase/fire_store.dart';
import 'package:app/features/chat_screen/data/model/user_message_model.dart';

abstract class GetUserMessageDatasource {
  Stream<List<UserMessageModel>> listenUserMessages(
      String id, String currentUserId);
}

class GetUserMessageDatasourceImpl implements GetUserMessageDatasource {
  @override
  Stream<List<UserMessageModel>> listenUserMessages(
      String id, String currentUserId) {
    return FireStore.fireStore
        .collection("users")
        .doc(id)
        .collection("message")
        .doc(currentUserId)
        .collection("chats")
        .orderBy('time', descending: false)
        .snapshots()
        .map((querySnapshot) => querySnapshot.docs
            .map((doc) => UserMessageModel.fromMap(doc.data(), docId: doc.id))
            .toList());
  }
}
