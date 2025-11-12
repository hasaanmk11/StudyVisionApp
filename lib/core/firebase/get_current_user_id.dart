import 'package:firebase_auth/firebase_auth.dart';

class GetCurrentUserId {
   static String currentUserId=FirebaseAuth.instance.currentUser!.uid;
}