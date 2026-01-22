import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  static FlutterLocalNotificationsPlugin _notification =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialization() async {
    AndroidInitializationSettings initializationSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    InitializationSettings settings = InitializationSettings(
      android: initializationSettings,
    );
    await _notification.initialize(settings);
  }

  static notificationDetails() {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        'chanel id',
        'channelName',
        importance: Importance.max,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      ),
    );
  }

  static Future<void> showNotification() async {
    return await _notification.show(
      0,
      'China vs Australia',
      'Start at 10:00 pm',
      notificationDetails(),
    );
  }
}
