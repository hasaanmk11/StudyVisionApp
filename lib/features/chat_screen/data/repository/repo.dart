import 'package:app/features/chat_screen/data/model/user_model.dart';
import 'package:app/features/chat_screen/data/datasource/user_chats_datasourse.dart';
import 'package:app/features/chat_screen/domain/repository/get_user_chat.dart';

class GetUserChatRepoImp implements GetUserChatRepo {
  final UserChatsDatasourceImp userChatsDatasource;
  GetUserChatRepoImp(this.userChatsDatasource);

  @override
  Stream<List<UserChatModel>> getUserChat(String name) {
    return userChatsDatasource.getUserChat(name);
  }
}
