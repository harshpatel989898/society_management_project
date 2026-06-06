import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  NotificationService({FirebaseMessaging? messaging})
    : messaging = messaging ?? FirebaseMessaging.instance;

  final FirebaseMessaging messaging;
}
