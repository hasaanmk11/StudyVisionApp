import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GetUserCategory {
  static Future<String> getUserCategory() async {
    final DocumentSnapshot<Map<String, dynamic>> data = await FireStore
        .fireStore
        .collection("users")
        .doc(GetCurrentUserId.currentUserId)
        .get();

    final maps = data.data();
    return maps!['category'];
  }
}
