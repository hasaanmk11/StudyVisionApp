import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/chat_screen/domain/repository/get_user_repository.dart';

class GetUserMessage {
  final GetUserMessageRepo getUserMessageRepo;
  GetUserMessage(this.getUserMessageRepo);

  Stream<List<UserMessageModel>> call(String id, String currentUserId) {
    return getUserMessageRepo.getUserMessages(id, currentUserId);
  }
}
