import '../models/notification_model.dart';
import 'mock_users.dart';

final mockNotifications = <NotificationModel>[
  NotificationModel(
    id: 'notif_1',
    type: NotificationType.like,
    actor: coachMila,
    postId: 'post_3',
    createdAt: DateTime(2026, 6, 25, 6, 48),
  ),
  NotificationModel(
    id: 'notif_2',
    type: NotificationType.comment,
    actor: kaiRunner,
    postId: 'post_3',
    previewText: '"Those presses moved smoothly. Strong session."',
    createdAt: DateTime(2026, 6, 25, 6, 32),
  ),
  NotificationModel(
    id: 'notif_3',
    type: NotificationType.follow,
    actor: novaLifts,
    createdAt: DateTime(2026, 6, 25, 4, 15),
  ),
  NotificationModel(
    id: 'notif_4',
    type: NotificationType.like,
    actor: sanaFlow,
    postId: 'post_3',
    createdAt: DateTime(2026, 6, 25, 3, 0),
    isRead: true,
  ),
  NotificationModel(
    id: 'notif_5',
    type: NotificationType.message,
    actor: marcoIron,
    previewText: '"Bro that bench session was absolutely 🔥"',
    createdAt: DateTime(2026, 6, 24, 22, 45),
    isRead: true,
  ),
  NotificationModel(
    id: 'notif_6',
    type: NotificationType.comment,
    actor: coachMila,
    postId: 'post_3',
    previewText: '"You kept the reps honest all the way through."',
    createdAt: DateTime(2026, 6, 24, 15, 20),
    isRead: true,
  ),
  NotificationModel(
    id: 'notif_7',
    type: NotificationType.follow,
    actor: kaiRunner,
    createdAt: DateTime(2026, 6, 23, 9, 30),
    isRead: true,
  ),
  NotificationModel(
    id: 'notif_8',
    type: NotificationType.like,
    actor: marcoIron,
    postId: 'post_3',
    createdAt: DateTime(2026, 6, 22, 18, 0),
    isRead: true,
  ),
];
