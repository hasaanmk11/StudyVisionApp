import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GetUserProfile {
  Future<String?> getUserImageUrl() async {
    try {
      final DocumentSnapshot<Map<String, dynamic>> data = await FireStore
          .fireStore
          .collection("users")
          .doc(GetCurrentUserId.currentUserId)
          .get();

      if (!data.exists) {
        return null;
      }
      print(data.data());
      final map = data.data();
      print(map?['imageUrl']);
      return map?['imageUrl'] as String?;
    } catch (e) {
      print("Error fetching user profile: $e");
      return null;
    }
  }
}
