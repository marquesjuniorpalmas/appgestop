// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

import './notification_service.dart';

class NotificationServiceImpl implements NotificationService {

  @override
  Future<String?> getSubscriptionId(String? playerId) async {
    if (playerId == null || playerId != OneSignal.User.pushSubscription.id) {
      
    }
    bool isGranted = OneSignal.Notifications.permission;
    if (!isGranted) {
      isGranted = await OneSignal.Notifications.requestPermission(true);
    }
    if (!isGranted) {
      await openAppSettings();
      return null;
    }

    return OneSignal.User.pushSubscription.id;
  }
}
