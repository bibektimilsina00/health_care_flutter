import 'dart:async';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  
  StreamController<String>? _notificationController;
  Stream<String> get notificationStream => _notificationController?.stream ?? const Stream.empty();

  Future<void> initialize() async {
    _notificationController = StreamController<String>.broadcast();
    
    // Initialize local notifications
    await _initializeLocalNotifications();
    
    // Initialize Firebase messaging
    await _initializeFirebaseMessaging();
  }

  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        _notificationController?.add(response.payload ?? '');
      },
    );
  }

  Future<void> _initializeFirebaseMessaging() async {
    // Request permission for notifications
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
    );

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _handleMessage(message);
    });

    // Handle background messages
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _notificationController?.add(message.data['payload'] ?? '');
    });
  }

  void _handleMessage(RemoteMessage message) {
    showLocalNotification(
      title: message.notification?.title ?? 'Healthcare App',
      body: message.notification?.body ?? 'You have a new notification',
      payload: message.data['payload'],
    );
  }

  Future<String?> getFirebaseToken() async {
    return await _firebaseMessaging.getToken();
  }

  Future<void> showLocalNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'healthcare_channel',
      'Healthcare Notifications',
      channelDescription: 'Notifications for healthcare app',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

    const NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch % 100000,
      title,
      body,
      platformDetails,
      payload: payload,
    );
  }

  Future<void> showChatNotification({
    required String senderName,
    required String message,
    required String consultationId,
  }) async {
    await showLocalNotification(
      title: 'New message from $senderName',
      body: message,
      payload: 'chat_$consultationId',
    );
  }

  Future<void> showConsultationNotification({
    required String title,
    required String body,
    required String consultationId,
  }) async {
    await showLocalNotification(
      title: title,
      body: body,
      payload: 'consultation_$consultationId',
    );
  }

  Future<void> showHealthReminderNotification({
    required String title,
    required String body,
  }) async {
    await showLocalNotification(
      title: title,
      body: body,
      payload: 'health_reminder',
    );
  }

  Future<void> scheduleNotification({
    required DateTime scheduledTime,
    required String title,
    required String body,
    String? payload,
  }) async {
    // Implementation for scheduled notifications
    // This would require additional setup with timezone plugin
  }

  Future<void> cancelAllNotifications() async {
    await _localNotifications.cancelAll();
  }

  Future<void> cancelNotification(int id) async {
    await _localNotifications.cancel(id);
  }

  void dispose() {
    _notificationController?.close();
  }
}
