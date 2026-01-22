import 'package:firebase_messaging/firebase_messaging.dart';

class FcmService {
  static Future<void> initialize() async {
    FirebaseMessaging.instance.requestPermission(
      sound: true,
      announcement: true,
      criticalAlert: true,
      carPlay: true,
      badge: true,
    );

    FirebaseMessaging.onMessage.listen(_hendaleMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_hendaleMessage);
    FirebaseMessaging.onBackgroundMessage(onBackGroundNotification);
  }

  static void _hendaleMessage(RemoteMessage message) {
    print(message.notification?.title);
    print(message.notification?.body);
    print(message.data);
  }

  static Future<String?> getToken() async {
    return FirebaseMessaging.instance.getToken();
  }

  static void listanTokenOnChange() {
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      {
        print(newToken);
      }
    });
  }
}

Future<void> onBackGroundNotification(RemoteMessage message) async {}
