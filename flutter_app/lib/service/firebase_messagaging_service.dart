import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'fcm_token_stored_service.dart';
import 'local_notification_service.dart';


@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (kDebugMode) debugPrint('Background Message: ${message.data}');
}

class FirebaseMessagingService {
  FirebaseMessagingService._internal();
  static final FirebaseMessagingService _instance =
      FirebaseMessagingService._internal();
  factory FirebaseMessagingService.instance() => _instance;

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  LocalNotificationsService? _localNotificationsService;

  Future<void> init({
    required LocalNotificationsService localNotificationsService,
  }) async {
    _localNotificationsService = localNotificationsService;

    await _handleToken();
    await _requestPermission();

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessage.listen(_onForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_onMessageOpenedApp);

    final initialMessage = await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      _onMessageOpenedApp(initialMessage);
    }
  }

  Future<void> _handleToken() async {
    String? token = await _firebaseMessaging.getToken();

    if (token == null) {
      if (kDebugMode) debugPrint('FCM Token is null, refreshing...');
      await Future.delayed(const Duration(seconds: 1));
      token = await _firebaseMessaging.getToken();
    }

    if (kDebugMode) {
      debugPrint('FCM Token: $token');
    }
    // Remove old token if a different user logs in
    await Get.find<FcmTokenStoredService>().deleteFcmToken();

    if (token != null) {
      await Get.find<FcmTokenStoredService>().saveFcmToken(token);
      if (kDebugMode) debugPrint('FCM Token: $token');
    }

    _firebaseMessaging.onTokenRefresh
        .listen((newToken) {
          if (kDebugMode) debugPrint('FCM Token Refreshed: $newToken');
          Get.find<FcmTokenStoredService>().saveFcmToken(newToken);
        })
        .onError((error) {
          if (kDebugMode) debugPrint('FCM Token Refresh Error: $error');
        });
  }

  Future<void> _requestPermission() async {
    final result = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (kDebugMode) {
      debugPrint('Notification Permission: ${result.authorizationStatus}');
    }
  }

  void _onForegroundMessage(RemoteMessage message) {
    if (kDebugMode) debugPrint('Foreground Message: ${message.data.toString()}');

    if (message.notification != null) {
      _localNotificationsService?.showNotification(
        message.notification!.title,
        message.notification!.body,
        payload: message.data.toString(),
      );
    }
  }

  void _onMessageOpenedApp(RemoteMessage message) {
    if (kDebugMode) debugPrint('App Opened by Notification: ${message.data}');
  }

  Future<String?> getToken() => _firebaseMessaging.getToken();
}
