import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/firebase_instance.dart';
import 'package:app/core/validators/validators.dart';
import 'package:app/features/auth/data/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> signup(String name, String email, String password);
  Future<UserModel> googleLogin();
  Future<UserModel> googleSigUp();
  Future<void> forgetPasswordData(
      BuildContext ctx, TextEditingController emailController);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel> login(String email, String password) async {
    try {
      if (email.isEmpty || password.isEmpty) {
        throw Exception('Email or password cannot be empty');
      }
      final credential =
          await FirestoreInstance.auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      final user = credential.user;
      await FireStore.fireStore.collection('users').doc(user?.uid).update({
        'onboarded': true,
      });
      if (user == null) throw Exception('Login failed: No user returned');

      return UserModel(
        id: user.uid,
        name: user.displayName ?? '',
        email: user.email ?? '',
        gender: '',
      );
    } on FirebaseAuthException catch (e) {
      throw e;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  static Future<void> setUserOnlineStatus(bool isOnline) async {
    final currentUserId = FirebaseAuth.instance.currentUser!.uid;
    await FireStore.fireStore.collection('users').doc(currentUserId).update({
      'isOnline': isOnline,
    });
  }

  static Future<void> setUserLastTime() async {
    final currentUserId = FirebaseAuth.instance.currentUser!.uid;
    await FireStore.fireStore.collection('users').doc(currentUserId).update({
      'lastSeen': DateTime.now(),
    });
  }

  @override
  Future<UserModel> signup(String name, String email, String password) async {
    try {
      if (name.isEmpty || email.isEmpty || password.isEmpty) {
        throw Exception('Name, email, or password cannot be empty');
      }
      if (!Validators.emailRegex.hasMatch(email)) {
        throw Exception('Invalid email format');
      }
      if (password.length < 6) {
        throw Exception('Password must be at least 6 characters');
      }

      final credential =
          await FirestoreInstance.auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      final user = credential.user;
      if (user == null) throw Exception('Signup failed');

      await user.updateDisplayName(name.trim());

      await FireStore.fireStore.collection('users').doc(user.uid).set({
        'id': user.uid,
        'name': user.displayName ?? name,
        'email': user.email ?? '',
        'createdAt': FieldValue.serverTimestamp(),
        'onboarded': false,
      });

      return UserModel(
        id: user.uid,
        name: user.displayName ?? '',
        email: user.email ?? '',
        gender: '',
      );
    } on FirebaseAuthException catch (e) {
      throw e;
    } catch (e) {
      throw Exception('Signup failed: $e');
    }
  }

  @override
  Future<UserModel> googleLogin() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn();

      await googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        return UserModel(id: "", name: "", email: "", gender: '');
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      final user = userCredential.user;
      await FireStore.fireStore.collection('users').doc(user?.uid).update({
        'onboarded': true,
      });
      if (user == null) {
        throw Exception("Google sign-in failed: Firebase user is null");
      }

      final userDoc =
          await FireStore.fireStore.collection("users").doc(user.uid).get();

      if (!userDoc.exists) {
        await FirebaseAuth.instance.signOut();
        await googleSignIn.signOut();
        throw Exception("User does not exist. Please sign up first.");
      }

      return UserModel(
        id: user.uid,
        name: user.displayName ?? "",
        email: user.email ?? "",
        gender: '',
      );
    } catch (e) {
      return UserModel(id: "", name: "", email: "", gender: '');
    }
  }

  @override
  Future<UserModel> googleSigUp() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn();

      await googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        return UserModel(id: "", name: "", email: "", gender: '');
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      final user = userCredential.user;
      if (user == null) {
        throw Exception("Google sign-in failed: Firebase user is null");
      }

      await FireStore.fireStore.collection('users').doc(user.uid).set({
        'id': user.uid,
        'name': user.displayName ?? "",
        'email': user.email ?? '',
        'createdAt': FieldValue.serverTimestamp(),
        'onboarded': false,
      });

      return UserModel(
        id: user.uid,
        name: user.displayName ?? "",
        email: user.email ?? "",
        gender: '',
      );
    } catch (error) {
      throw Exception("Google Sign-In failed: $error");
    }
  }

  @override
  Future<void> forgetPasswordData(
      BuildContext ctx, TextEditingController emailController) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(content: Text("Password reset email sent!")),
      );
      Navigator.pop(ctx);
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        SnackBar(content: Text(e.message ?? "An error occurred")),
      );
    }
  }
}
