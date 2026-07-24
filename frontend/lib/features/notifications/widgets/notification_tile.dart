import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_date_utils.dart';
import '../../../core/navigation/app_routes.dart';
import '../../../features/chat/services/chat_store.dart';
import '../../../shared/models/notification_model.dart';
import '../../../shared/widgets/user_avatar.dart';
import '../services/notification_store.dart';

class NotificationTile extends StatelessWidget {
  final NotificationModel notification;

  const NotificationTile({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        NotificationStore.markRead(notification.id);
        if (notification.type == NotificationType.message) {
          final conv = ChatStore.getOrCreateConversation(notification.actor);
          Navigator.pushNamed(context, AppRoutes.chatDetail, arguments: conv);
        } else {
          Navigator.pushNamed(context, AppRoutes.profile, arguments: notification.actor);
        }
      },
      child: Container(
        color: notification.isRead
            ? Colors.transparent
            : AppColors.accent.withValues(alpha: 0.06),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                UserAvatar(radius: 22, name: notification.actor.displayName),
                Positioned(
                  bottom: -4,
                  right: -4,
                  child: _NotifTypeIcon(type: notification.type),
                ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.primaryText,
                        height: 1.4,
                      ),
                      children: [
                        TextSpan(
                          text: notification.actor.displayName,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        TextSpan(text: ' ${_actionText(notification.type)}'),
                      ],
                    ),
                  ),
                  if (notification.previewText != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        notification.previewText!,
                        style: const TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 13,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    formatTimeAgo(notification.createdAt),
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (!notification.isRead)
              Padding(
                padding: const EdgeInsets.only(left: 8, top: 6),
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _actionText(NotificationType type) {
    return switch (type) {
      NotificationType.like => 'liked your post.',
      NotificationType.comment => 'commented on your post.',
      NotificationType.follow => 'started following you.',
      NotificationType.message => 'sent you a message.',
    };
  }
}

class _NotifTypeIcon extends StatelessWidget {
  final NotificationType type;

  const _NotifTypeIcon({required this.type});

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (type) {
      NotificationType.like => (Icons.favorite, Colors.redAccent),
      NotificationType.comment => (Icons.chat_bubble, AppColors.accent),
      NotificationType.follow => (Icons.person_add, Colors.blueAccent),
      NotificationType.message => (Icons.send, AppColors.accent),
    };

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.background, width: 1.5),
      ),
      child: Icon(icon, size: 9, color: Colors.white),
    );
  }
}
