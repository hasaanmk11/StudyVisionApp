import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationInitial());

  Future<void> isNotificationEN(bool isTrue) async {
    await FireStore.fireStore
        .collection("users")
        .doc(GetCurrentUserId.currentUserId)
        .update({"isNotification": isTrue});
  }

  Future<bool> GetisNotificationEN() async {
    final DocumentSnapshot<Map<String, dynamic>> data = await FireStore
        .fireStore
        .collection("users")
        .doc(GetCurrentUserId.currentUserId)
        .get();
    final result = data.data();
    return result!['isNotification'];
  }
}
