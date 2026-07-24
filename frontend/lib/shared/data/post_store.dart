import 'package:flutter/foundation.dart';

import '../models/comment_model.dart';
import '../models/post_model.dart';
import 'mock_comments.dart';
import 'mock_posts.dart';

/// In-memory post store backed by a [ValueNotifier].
///
/// Both [FeedScreen] (read) and [UploadScreen] (write) reference this
/// singleton. No third-party state management library is used.
class PostStore {
  PostStore._();

  /// The live list of posts. Pre-populated from [mockPosts] with accurate
  /// comment counts resolved from [mockCommentsByPostId].
  static final ValueNotifier<List<PostModel>> posts =
      ValueNotifier<List<PostModel>>(
    mockPosts
        .map(
          (post) => post.copyWith(
            commentCount:
                mockCommentsByPostId[post.id]?.length ?? post.commentCount,
          ),
        )
        .toList(growable: false),
  );

  /// Prepends [post] to the top of the feed.
  static void addPost(PostModel post) {
    posts.value = [post, ...posts.value];
  }

  /// Toggles the like state of the post identified by [postId].
  static void toggleLike(String postId) {
    posts.value = posts.value
        .map((post) {
          if (post.id != postId) return post;
          final nextLikeCount = post.isLiked
              ? (post.likeCount > 0 ? post.likeCount - 1 : 0)
              : post.likeCount + 1;
          return post.copyWith(
            isLiked: !post.isLiked,
            likeCount: nextLikeCount,
          );
        })
        .toList(growable: false);
  }

  /// Adds a comment to a post and updates the count.
  static void addComment(String postId, CommentModel comment) {
    // 1. Update the mock data source so future reads see it.
    final existingComments = mockCommentsByPostId[postId] ?? [];
    mockCommentsByPostId[postId] = [...existingComments, comment];

    // 2. Update the live feed state so the UI reacts immediately.
    posts.value = posts.value
        .map((post) {
          if (post.id != postId) return post;
          return post.copyWith(
            commentCount: post.commentCount + 1,
          );
        })
        .toList(growable: false);
  }
}
