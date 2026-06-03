import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
        InitializationSettings(
      android: androidSettings,
    );

    await notifications.initialize(settings);
  }

  static Future<void> showDeadlineNotification({
    required String title,
    required String deadline,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'aimly_deadline_channel',
      'Deadline Notification',
      channelDescription:
          'Notifikasi pengingat deadline tugas AIMLY',

      importance: Importance.max,
      priority: Priority.high,

      playSound: true,

      styleInformation:
          BigTextStyleInformation(''),

      ticker: 'AIMLY',
    );

    const NotificationDetails details =
        NotificationDetails(
      android: androidDetails,
    );

    await notifications.show(
      DateTime.now().millisecond,
      '🚨 DEADLINE HARI INI!',
      '$title harus dikumpulkan sebelum $deadline.\nJangan lupa dikerjakan ya 💪',
      details,
    );
  }
}