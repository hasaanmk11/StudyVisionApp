import 'package:app/app.dart';

import 'package:app/core/firebase/init.dart';
import 'package:app/core/services/notification.dart';

import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initfirebase();

  await NotificationService.initialize();
  runApp(MyApp());
}
