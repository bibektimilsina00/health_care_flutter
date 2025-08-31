import 'package:health_care/app/dependency_injection.dart';
import 'package:health_care/app/services/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

Future init() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // Firebase initialization failed - continue without it for now
    debugPrint('Firebase initialization failed: $e');
  }

  // Setup dependency injection
  await setupLocator();

  // Initialize notification service
  try {
    await getIt<NotificationService>().initialize();
  } catch (e) {
    debugPrint('Notification service initialization failed: $e');
  }
}
