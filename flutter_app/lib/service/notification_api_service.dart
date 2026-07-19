import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../backend/secure_api_controller.dart';
import 'fcm_token_stored_service.dart';

class NotificationApiService extends GetxService {
  Future<void> postFcmToken() async {
    try {
      final deviceInfoPlugin = DeviceInfoPlugin();
      final savedFcmToken = await Get.find<FcmTokenStoredService>()
          .getFcmToken();

      String deviceId = '';
      String deviceType = '';

      if (Platform.isAndroid) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        deviceId = androidInfo.id;
        deviceType = 'android';
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        deviceId = iosInfo.identifierForVendor ?? '';
        deviceType = 'ios';
      } else {
        deviceId = 'unknown';
        deviceType = 'unknown';
      }

      final secureApiController = Get.find<SecureApiController>();
      await secureApiController.ensureInitialized();
      await secureApiController.api!.setupFcm(
        fcmToken: savedFcmToken ?? '',
        deviceId: deviceId,
        deviceType: deviceType,
      );
    } catch (e) {
      if (kDebugMode) debugPrint('❌ postFcmToken() error: $e');
    }
  }
}
