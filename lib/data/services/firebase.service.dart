import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class FirebaseService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  Future<void> initNotifications() async {
    if (kIsWeb) {
      print(" Web FCM Setup...");

      await _messaging.requestPermission();

      String? token = await _messaging.getToken(
        vapidKey:
            " BJt1UKcbFhNlS3ilmQTBrh2C3VYRfXTa-mCSX5QrlHsgtI8KsjSTmwWxuQbNBokdhGMbzzhE1Z3LPnJp-4FtqZU ",
      );

      print(" Web FCM Token: $token");

      FirebaseMessaging.onMessage.listen((message) {
        print(" Web Message: ${message.notification?.title}");
        print(" ${message.notification?.body}");
      });
    } else {
      print(" Mobile FCM Setup...");
      await _messaging.requestPermission();

      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
            alert: true,
            badge: true,
            sound: true,
          );

      String? token = await _messaging.getToken();
      print(" FCM Token: $token");

      const androidDetails = AndroidNotificationDetails(
        'default_channel',
        'Notifications',
        channelDescription: 'Default Channel',
        importance: Importance.max,
        priority: Priority.high,
      );

      const notificationDetails = NotificationDetails(android: androidDetails);

      FirebaseMessaging.onMessage.listen((message) {
        final notification = message.notification;
        if (notification != null) {
          _localNotifications.show(
            0,
            notification.title,
            notification.body,
            notificationDetails,
          );
        }
      });
    }
  }
}
