import 'package:final_project/firebase_options.dart';
import 'package:final_project/screens/todo_list_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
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
        vapidKey: "434e9bXhdHJC0rRsf01qrQnGSq0sg1D3sCanGRgZlr8",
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

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Received background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  print('Starting Firebase initialization...');
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    print('Firebase initialized successfully.');
  } catch (e) {
    print('Firebase initialization failed: $e');
  }
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  final firebaseService = FirebaseService();
  await firebaseService.initNotifications();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await FirebaseService().initNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: TodoListScreen(),
    );
  }
}
