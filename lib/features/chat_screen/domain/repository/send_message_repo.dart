import 'package:app/features/chat_screen/data/model/user_message_model.dart';

abstract class SendMessageRepo {
  Future<void>sendChatMessage(String id, UserMessageModel model);
}