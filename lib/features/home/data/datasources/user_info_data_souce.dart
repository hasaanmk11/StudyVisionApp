import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/firebase_instance.dart';
import 'package:app/features/auth/data/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class UserInfoDataSouce {
  Future<UserModel> getuser();
}

class UserRemoteDataSourceImpl implements UserInfoDataSouce {
  @override
  Future<UserModel> getuser() async {
    try {
      final user = FirestoreInstance.auth.currentUser;
      if (user == null) {
        throw Exception('No user is currently signed in');
      }

      final userDoc = await FireStore.fireStore
          .collection('users')
          .doc(user.uid)
          .get();

      if (!userDoc.exists) {
        throw Exception('User data not found in Firestore');
      }

      final data = userDoc.data()!;

      if (data['id'] == null || data['name'] == null || data['email'] == null) {
        throw Exception('Invalid user data: missing required fields');
      }

      return UserModel.fromJson(data);
    } on FirebaseException catch (e) {
      throw Exception('Firestore error: ${e.message ?? "Unknown error"}');
    } catch (e) {
      throw Exception('Failed to fetch user info: $e');
    }
  }
}
