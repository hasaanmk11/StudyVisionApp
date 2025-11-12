import 'package:app/features/room_call/data/model/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRemoteDataSource {
  final FirebaseFirestore firestore;
  ChatRemoteDataSource(this.firestore);

  Stream<List<MessageModel>> messagesStream(String roomId) {
    return firestore
    
        .collection('rooms')
        .doc(roomId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snap) => snap.docs.map((d) => MessageModel.fromDoc(d)).toList());
  }

  Future<void> sendMessage(String roomId, MessageModel message) async {
    await firestore
        .collection('rooms')
        .doc(roomId)
        .collection('messages')
        .add(message.toMap());
  }
}
