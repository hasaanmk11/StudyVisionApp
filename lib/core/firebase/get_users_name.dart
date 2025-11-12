import 'package:app/core/firebase/fire_store.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GetUsersName {
  static Future<String?> getUserName(String id) async {
    try {
      final doc = await FireStore.fireStore
          .collection("users")
          .doc(id)
          .get();

      if (!doc.exists) {
        print("User document not found.");
        return null;
      }

      final data = doc.data();
      return data?['name'] as String?;
    } on FirebaseException catch (e) {
      print("Firebase error: ${e.message}");
      return null;
    } catch (e) {
      print("Unexpected error: $e");
      return null;
    }
  }
}