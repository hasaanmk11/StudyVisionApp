import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/message.dart';

class MessageModel extends Message {
  MessageModel({
    required String id,
    required String senderId,
    required String text,
    required DateTime timestamp,
  }) : super(id: id, senderId: senderId, text: text, timestamp: timestamp);

  factory MessageModel.fromDoc(QueryDocumentSnapshot doc) {
    final d = doc.data()! as Map<String, dynamic>;
    return MessageModel(
      id: doc.id,
      senderId: d['senderId'] as String,
      text: d['text'] as String,
      timestamp: (d['timestamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
        'senderId': senderId,
        'text': text,
        'timestamp': timestamp,
      };
}
