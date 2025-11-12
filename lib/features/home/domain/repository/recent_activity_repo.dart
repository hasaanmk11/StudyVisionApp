import 'package:app/features/chat_screen/data/model/user_message_model.dart';

abstract class RecentMessagesRepository {
  Stream<List<UserMessageModel>> getRecentMessages(String currentUserId);
}
