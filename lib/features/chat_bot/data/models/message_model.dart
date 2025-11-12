import '../../domain/entities/message.dart';

class MessageModel extends Message {
  MessageModel({required String text, required bool isUser})
      : super(text: text, isUser: isUser);

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      text: json['text'] ?? '',
      isUser: false,
    );
  }
}
