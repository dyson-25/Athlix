import 'user_model.dart';

enum NotificationType { like, comment, follow, message }

class NotificationModel {
  final String id;
  final NotificationType type;
  final UserModel actor;
  final String? postId;
  final String? previewText;
  final DateTime createdAt;
  final bool isRead;

  const NotificationModel({
    required this.id,
    required this.type,
    required this.actor,
    this.postId,
    this.previewText,
    required this.createdAt,
    this.isRead = false,
  });

  NotificationModel copyWith({bool? isRead}) {
    return NotificationModel(
      id: id,
      type: type,
      actor: actor,
      postId: postId,
      previewText: previewText,
      createdAt: createdAt,
      isRead: isRead ?? this.isRead,
    );
  }
}
