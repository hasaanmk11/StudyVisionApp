import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/chat_screen/domain/repository/send_message_repo.dart';

class SendChatMessage {
  final SendMessageRepo sendmessage;
  SendChatMessage(this.sendmessage);
  Future<void>call(String id,UserMessageModel model)async{
    await sendmessage.sendChatMessage(id,model);

  }
}