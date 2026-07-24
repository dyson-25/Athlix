import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/models/notification_model.dart';
import '../../../shared/widgets/app_empty_state.dart';
import '../services/notification_store.dart';
import '../widgets/notification_tile.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Custom header row
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 8, 8),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Notifications',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // "Mark all read" — only visible when unread items exist
                ValueListenableBuilder<List<NotificationModel>>(
                  valueListenable: NotificationStore.notifications,
                  builder: (context, notifs, _) {
                    final hasUnread = notifs.any((n) => !n.isRead);
                    if (!hasUnread) return const SizedBox.shrink();
                    return TextButton(
                      onPressed: NotificationStore.markAllRead,
                      child: const Text(
                        'Mark all read',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontSize: 13,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const Divider(height: 1, color: AppColors.border),

          // Notification list
          Expanded(
            child: ValueListenableBuilder<List<NotificationModel>>(
              valueListenable: NotificationStore.notifications,
              builder: (context, notifications, _) {
                if (notifications.isEmpty) {
                  return const AppEmptyState(
                    icon: Icons.notifications_none_outlined,
                    title: 'No notifications yet',
                    subtitle:
                        'Activity from your followers will appear here.',
                  );
                }

                return ListView.separated(
                  itemCount: notifications.length,
                  separatorBuilder: (context, index) => const Divider(
                    height: 1,
                    color: AppColors.border,
                  ),
                  itemBuilder: (context, index) {
                    return NotificationTile(
                        notification: notifications[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
