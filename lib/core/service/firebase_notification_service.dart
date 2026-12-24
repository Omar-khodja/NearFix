import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
class FirebaseNotificationService {
  new({required this.messaging});
  final FirebaseMessaging messaging;
  final _local = FlutterLocalNotificationsPlugin();

  static const _channel = AndroidNotificationChannel(
    'requests',
    'Reservation requests',
    importance: Importance.high,
  );

  Future<void> _setupPopup() async {
    await _local.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
    );
    await _local
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_channel);
  }

  Future<void> initialize() async {
        await _setupPopup(); // added

    await messaging.requestPermission(alert: true, badge: true, sound: true);

    // 1. listen for the fid and save it
    messaging.onRegistered.listen(_saveFid);

    // 2. register now if logged in, and again after every login
    FirebaseAuth.instance.authStateChanges().listen((user) async {
      if (user == null) return;
      try {
        await messaging.register();
      } catch (e) {
        AppLogger.i("register failed: $e");
      }
    });

    FirebaseMessaging.onMessage.listen((message) async {
      AppLogger.i("New notification: ${message.notification?.title}");

      final n = message.notification;
      if (n == null || n.android == null) return;

      await _local.show(
        id: message.hashCode,
        title: n.title,
        body: n.body,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
      );
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      AppLogger.i("Notification clicked");
    });
  }

  Future<void> _saveFid(String fid) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'fid': fid,
      }, SetOptions(merge: true));
      AppLogger.i("fid saved for $uid");
    } catch (e) {
      AppLogger.i("fid save failed: $e");
    }
  }
}
