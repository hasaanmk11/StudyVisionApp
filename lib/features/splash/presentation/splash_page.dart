import 'package:app/core/firebase/fire_store.dart';
import 'package:app/features/auth/presentation/pages/pravicy_page.dart';
import 'package:app/features/home/presentation/pages/homescreen/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _startSplash();
  }

  Future<void> _startSplash() async {
    await Future.delayed(const Duration(seconds: 3));
    final loggedIn = await isLogined();

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              loggedIn ? const HomeScreen() : const PrivacyPolicyPage(),
        ),
      );
    }
  }

  Future<bool> isLogined() async {
    final user = FirebaseAuth.instance.currentUser;


    if (user == null) return false;

    final userDoc =
        await FireStore.fireStore.collection("users").doc(user.uid).get();

    if (!userDoc.exists) return false;

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "StudyVision",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
