import 'package:app/features/chat_screen/data/datasource/get_user_message_datasource.dart';
import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/chat_screen/domain/repository/get_user_repository.dart';

class GetUserMessageRepoImpl implements GetUserMessageRepo {
  final GetUserMessageDatasourceImpl datasource;
  GetUserMessageRepoImpl(this.datasource);

  @override
  Stream<List<UserMessageModel>> getUserMessages(
      String id, String currentUserID) {
    return datasource.listenUserMessages(id, currentUserID);
  }
}
