import 'package:flutter/foundation.dart';

import '../../../shared/data/mock_notifications.dart';
import '../../../shared/models/notification_model.dart';

/// In-memory notification store backed by [ValueNotifier].
class NotificationStore {
  NotificationStore._();

  static final ValueNotifier<List<NotificationModel>> notifications =
      ValueNotifier<List<NotificationModel>>(
    List<NotificationModel>.from(mockNotifications),
  );

  static int get unreadCount =>
      notifications.value.where((n) => !n.isRead).length;

  static void markRead(String id) {
    notifications.value = notifications.value
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList(growable: false);
  }

  static void markAllRead() {
    notifications.value = notifications.value
        .map((n) => n.copyWith(isRead: true))
        .toList(growable: false);
  }
}
