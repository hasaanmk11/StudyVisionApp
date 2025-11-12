import 'package:app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> initfirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}
