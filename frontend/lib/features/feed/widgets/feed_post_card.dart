import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/models/post_model.dart';
import '../../../shared/widgets/user_avatar.dart';

class FeedPostCard extends StatelessWidget {
  final PostModel post;
  final VoidCallback onLikeToggle;
  final VoidCallback onCommentTap;
  final VoidCallback onUserTap;

  const FeedPostCard({
    super.key,
    required this.post,
    required this.onLikeToggle,
    required this.onCommentTap,
    required this.onUserTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PostHeader(post: post, onTap: onUserTap),
            const SizedBox(height: 16),
            _PostMedia(post: post),
            const SizedBox(height: 16),
            Text(post.caption, style: const TextStyle(height: 1.4)),
            if (post.tags.isNotEmpty) ...[
              const SizedBox(height: 8),
              _PostTags(tags: post.tags),
            ],
            const SizedBox(height: 16),
            _PostActions(
              post: post,
              onLikeToggle: onLikeToggle,
              onCommentTap: onCommentTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _PostHeader extends StatelessWidget {
  final PostModel post;
  final VoidCallback onTap;

  const _PostHeader({required this.post, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Row(
        children: [
          UserAvatar(radius: 22, name: post.user.displayName),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.user.displayName,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  '@${post.user.username}',
                  style: const TextStyle(color: AppColors.secondaryText),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.secondaryText),
        ],
      ),
    );
  }
}

class _PostMedia extends StatelessWidget {
  final PostModel post;

  const _PostMedia({required this.post});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 300,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.grey.shade900, const Color(0xFF101F05)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  post.hasVideo ? 'Workout Clip' : 'Post Preview',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Center(
              child: Icon(
                post.hasVideo ? Icons.play_circle_fill : Icons.image_rounded,
                size: 88,
                color: AppColors.accent,
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Text(
                post.hasVideo
                    ? 'Video-ready card structure in place for a future player.'
                    : 'Media placeholder ready for richer post types.',
                style: const TextStyle(color: AppColors.secondaryText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PostTags extends StatelessWidget {
  final List<String> tags;

  const _PostTags({required this.tags});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: tags
          .map(
            (tag) => Text(
              tag,
              style: const TextStyle(
                color: AppColors.accent,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          )
          .toList(growable: false),
    );
  }
}

class _PostActions extends StatelessWidget {
  final PostModel post;
  final VoidCallback onLikeToggle;
  final VoidCallback onCommentTap;

  const _PostActions({
    required this.post,
    required this.onLikeToggle,
    required this.onCommentTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onLikeToggle,
          icon: Icon(
            post.isLiked ? Icons.favorite : Icons.favorite_border,
            color: post.isLiked ? AppColors.accent : AppColors.primaryText,
          ),
        ),
        Text('${post.likeCount}'),
        const SizedBox(width: 8),
        IconButton(
          onPressed: onCommentTap,
          icon: const Icon(Icons.comment_outlined),
        ),
        Text('${post.commentCount}'),
      ],
    );
  }
}
