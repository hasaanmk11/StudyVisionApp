import 'package:app/features/room_call/domain/repositories/chat_repo.dart';

import '../entities/message.dart';


class SendMessage {
  final ChatRepository repository;
  SendMessage(this.repository);

  Future<void> call(String roomId, Message message) =>
      repository.sendMessage(roomId, message);
}
