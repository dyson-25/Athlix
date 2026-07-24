import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_date_utils.dart';
import '../../../shared/models/conversation_model.dart';
import '../../../shared/widgets/user_avatar.dart';

class ConversationTile extends StatelessWidget {
  final ConversationModel conversation;
  final VoidCallback onTap;

  const ConversationTile({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final lastMsg = conversation.lastMessage;

    return ListTile(
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Stack(
        clipBehavior: Clip.none,
        children: [
          UserAvatar(radius: 24, name: conversation.participant.displayName),
          if (conversation.isOnline)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 13,
                height: 13,
                decoration: BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
              ),
            ),
        ],
      ),
      title: Text(
        conversation.participant.displayName,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: lastMsg != null
          ? Text(
              lastMsg.content,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.secondaryText),
            )
          : const Text(
              'Start a conversation',
              style: TextStyle(
                color: AppColors.secondaryText,
                fontStyle: FontStyle.italic,
              ),
            ),
      trailing: lastMsg != null
          ? Text(
              formatTimeAgo(lastMsg.createdAt),
              style: const TextStyle(
                color: AppColors.secondaryText,
                fontSize: 12,
              ),
            )
          : null,
      onTap: onTap,
    );
  }
}
