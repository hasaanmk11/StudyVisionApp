import 'package:app/features/chat_screen/data/datasource/send_message_datasource.dart';
import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/chat_screen/domain/repository/send_message_repo.dart';


class SendChatRep implements SendMessageRepo {
  final SendMessageDatasourceImpl sendMessageDatasourceImpl;
  SendChatRep(this.sendMessageDatasourceImpl);
  @override
  Future<void> sendChatMessage(String id, UserMessageModel model) async {
    sendMessageDatasourceImpl.sendUserChat(id,model);
  }
}
