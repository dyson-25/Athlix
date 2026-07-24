import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/navigation/app_routes.dart';
import '../../../shared/data/post_store.dart';
import '../../../shared/models/post_model.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/app_empty_state.dart';
import '../widgets/comments_bottom_sheet.dart';
import '../widgets/feed_post_card.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  void _openProfile(BuildContext context, UserModel user) {
    Navigator.pushNamed(context, AppRoutes.profile, arguments: user);
  }

  Future<void> _showComments(BuildContext context, PostModel post) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CommentsBottomSheet(post: post),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<PostModel>>(
      valueListenable: PostStore.posts,
      builder: (context, posts, _) {
        if (posts.isEmpty) {
          return Scaffold(
            appBar: AppBar(
              title: const Text(
                'Athlix',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 1.2,
                  fontSize: 24,
                ),
              ),
              centerTitle: false,
              actions: [
                IconButton(
                  icon: const Icon(Icons.send_outlined),
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.chat),
                ),
              ],
            ),
            body: const AppEmptyState(
              icon: Icons.feed_outlined,
              title: 'Your feed is empty',
              subtitle: 'Follow other athletes to see their posts here.',
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Athlix',
              style: TextStyle(
                fontFamily: 'Roboto', // Replace with a custom font if available
                fontWeight: FontWeight.w900,
                fontStyle: FontStyle.italic,
                letterSpacing: 1.2,
                fontSize: 24,
              ),
            ),
            centerTitle: false,
            actions: [
              IconButton(
                icon: const Icon(Icons.send_outlined),
                onPressed: () => Navigator.pushNamed(context, AppRoutes.chat),
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: () => Future.delayed(const Duration(seconds: 1)),
            color: AppColors.accent,
            backgroundColor: AppColors.surface,
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];

                return FeedPostCard(
                  post: post,
                  onLikeToggle: () => PostStore.toggleLike(post.id),
                  onCommentTap: () => _showComments(context, post),
                  onUserTap: () => _openProfile(context, post.user),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
