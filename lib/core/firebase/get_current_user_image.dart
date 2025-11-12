import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GetCurrentUserImage {
  static Future<String?> getUserImage() async {
    try {
      final doc = await FireStore.fireStore
          .collection("users")
          .doc(GetCurrentUserId.currentUserId)
          .get();

      if (!doc.exists) {
        print("User document not found.");
        return null;
      }

      final data = doc.data();
      return data?['imageUrl'] as String?;
    } on FirebaseException catch (e) {
      print("Firebase error: ${e.message}");
      return null;
    } catch (e) {
      print("Unexpected error: $e");
      return null;
    }
  }
}
