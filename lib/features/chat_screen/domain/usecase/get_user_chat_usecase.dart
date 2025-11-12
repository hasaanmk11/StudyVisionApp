import 'package:app/features/chat_screen/data/model/user_model.dart';
import 'package:app/features/chat_screen/domain/repository/get_user_chat.dart';

class GetUserChatUsecase {
  final GetUserChatRepo getChatRepo;
  GetUserChatUsecase(this.getChatRepo);

  Stream<List<UserChatModel>> call(String name) {
    return getChatRepo.getUserChat(name);
  }
}
