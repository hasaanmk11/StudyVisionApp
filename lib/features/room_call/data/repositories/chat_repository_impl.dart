import 'package:app/features/room_call/data/model/message_model.dart';
import 'package:app/features/room_call/domain/repositories/chat_repo.dart';

import '../../domain/entities/message.dart';

import '../datasources/chat_remote_data_source.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remote;
  ChatRepositoryImpl(this.remote);

  @override
  Stream<List<Message>> getMessages(String roomId) =>
      remote.messagesStream(roomId).map((ms) => ms.cast<Message>());

  @override
  Future<void> sendMessage(String roomId, Message message) async {
    final model = MessageModel(
      id: message.id,
      senderId: message.senderId,
      text: message.text,
      timestamp: message.timestamp,
    );
    await remote.sendMessage(roomId, model);
  }
}
