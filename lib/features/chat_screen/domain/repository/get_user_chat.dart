import 'package:app/features/chat_screen/data/model/user_model.dart';

abstract class GetUserChatRepo {
  Stream<List<UserChatModel>> getUserChat(String name);
}
