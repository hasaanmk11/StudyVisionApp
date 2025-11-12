import '../entities/message.dart';

abstract class ChatRepository {
  Stream<List<Message>> getMessages(String roomId);
  Future<void> sendMessage(String roomId, Message message);
}
