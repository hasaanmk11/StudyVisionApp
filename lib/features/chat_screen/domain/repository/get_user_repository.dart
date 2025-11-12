import 'package:app/features/chat_screen/data/model/user_message_model.dart';

abstract class GetUserMessageRepo {
  Stream<List<UserMessageModel>> getUserMessages(
      String id, String currentUserId);
}
