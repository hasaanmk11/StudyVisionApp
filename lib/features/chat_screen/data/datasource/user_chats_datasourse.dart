import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:app/features/chat_screen/data/model/user_model.dart';

abstract class UserChatsDatasource {
  Stream<List<UserChatModel>> getUserChat(String name);
}

class UserChatsDatasourceImp implements UserChatsDatasource {
  @override
  Stream<List<UserChatModel>> getUserChat(String name) {
    if (name.isEmpty) {
      return FireStore.fireStore.collection("users").snapshots().map(
            (snapshot) => snapshot.docs
                .where(
                  (element) => element.id != GetCurrentUserId.currentUserId,
                )
                .map((e) => UserChatModel.fromMap(e.data()))
                .toList(),
          );
    } else {
      return FireStore.fireStore
          .collection("users")
          .orderBy('name')
          .startAt([name])
          .endAt(['$name\uf8ff'])
          .snapshots()
          .map((snapshot) => snapshot.docs
              .map((e) => UserChatModel.fromMap(e.data()))
              .toList());
    }
  }
}
