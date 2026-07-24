import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/navigation/app_routes.dart';
import '../models/comment_model.dart';
import 'user_avatar.dart';

class CommentTile extends StatelessWidget {
  final CommentModel comment;
  final bool showDivider;

  const CommentTile({
    super.key,
    required this.comment,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.profile,
              arguments: comment.user,
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),
            child: Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                UserAvatar(
                  radius: 18,
                  name: comment.user.displayName,
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment:
                            WrapCrossAlignment.center,
                        children: [
                          Text(
                            comment.user.displayName,
                            style: const TextStyle(
                              fontWeight:
                                  FontWeight.w700,
                            ),
                          ),

                          Text(
                            '@${comment.user.username}',
                            style: const TextStyle(
                              color: AppColors
                                  .secondaryText,
                            ),
                          ),

                          Text(
                            _formatTimeAgo(
                              comment.createdAt,
                            ),
                            style: const TextStyle(
                              color: AppColors
                                  .secondaryText,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      Text(comment.content),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        if (showDivider)
          const Divider(
            height: 1,
            color: AppColors.border,
          ),
      ],
    );
  }

  String _formatTimeAgo(
    DateTime createdAt,
  ) {
    final difference =
        DateTime.now().difference(createdAt);

    if (difference.isNegative) {
      return 'now';
    }

    if (difference.inMinutes < 1) {
      return 'now';
    }

    if (difference.inHours < 1) {
      return '${difference.inMinutes}m';
    }

    if (difference.inDays < 1) {
      return '${difference.inHours}h';
    }

    return '${difference.inDays}d';
  }
}