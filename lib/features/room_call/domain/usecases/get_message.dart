import 'package:app/features/room_call/domain/repositories/chat_repo.dart';

import '../entities/message.dart';


class GetMessages {
  final ChatRepository repository;
  GetMessages(this.repository);

  Stream<List<Message>> call(String roomId) => repository.getMessages(roomId);
}
