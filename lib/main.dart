import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:live_score_app/app.dart';
import 'package:live_score_app/messaging/fcm_service.dart';
import 'package:live_score_app/messaging/local_notification_service.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FcmService.initialize();
  print(await FcmService.getToken());
  FcmService.listanTokenOnChange();
  await LocalNotificationService.initialization();
  runApp(const LiveScoreApp());
}

//la@gmail.com
//121212
