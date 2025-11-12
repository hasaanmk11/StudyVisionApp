import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/home/domain/repository/recent_activity_repo.dart';



class GetRecentMessages {
  final RecentMessagesRepository repository;

  GetRecentMessages(this.repository);

  Stream<List<UserMessageModel>> call(String currentUserId) {
    return repository.getRecentMessages(currentUserId);
  }
}
