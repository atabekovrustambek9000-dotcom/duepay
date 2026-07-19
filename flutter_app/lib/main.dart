import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:xanzu/app/app.dart';
import 'package:xanzu/firebase_options.dart';
import 'service/fcm_token_stored_service.dart';
import 'service/firebase_messagaging_service.dart';
import 'service/local_notification_service.dart';

void main() async {
  await _initializeServices();
  runApp(const MyApp());
}

Future<void> _initializeServices() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Get.lazyPut<FcmTokenStoredService>(
    () => FcmTokenStoredService(),
    fenix: true,
  );

  // Initialize local notifications
  await LocalNotificationsService.instance().init();

  // Initialize Firebase messaging
  await FirebaseMessagingService.instance().init(
    localNotificationsService: LocalNotificationsService.instance(),
  );
}
