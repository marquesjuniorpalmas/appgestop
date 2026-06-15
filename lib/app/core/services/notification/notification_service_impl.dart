// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:onesignal_flutter/onesignal_flutter.dart';

import './notification_service.dart';

class NotificationServiceImpl implements NotificationService {
  @override
  Future<String?> getSubscriptionId(String? playerId) async {
    if (playerId == null || playerId != OneSignal.User.pushSubscription.id) {
      OneSignal.Notifications.requestPermission(true);
      if (!OneSignal.Notifications.permission) {
        return null;
      }
    }

    return OneSignal.User.pushSubscription.id;
  }
}
