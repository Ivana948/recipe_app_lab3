//service za firebase push notifikacii
//obrabotuva poraki i prikazuva lokalni izvestuvanja

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import '../firebase_options.dart';
import 'local_notification_service.dart';

//obrabotka na poraki koga aplikacijata e vo pozadina
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(
    RemoteMessage message,
    ) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  debugPrint('Background message: ${message.messageId}');
}

class NotificationService {
  static final FirebaseMessaging _messaging =
      FirebaseMessaging.instance;

  //inicijalizacija na notifikaciite
  static Future<void> initialize() async {
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    _messaging.onRegistered.listen((String fid) {
      debugPrint('Firebase Installation ID: $fid');
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint(
        'Received notification: ${message.notification?.title}',
      );

      LocalNotificationService.showNotification(
        title: message.notification?.title ?? 'Recipe App',
        body: message.notification?.body ?? 'You have a new notification!',
      );
    });

    //registracija na firebase messaging
    await _messaging.register();
  }
}
