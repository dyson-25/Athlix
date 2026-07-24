import 'package:flutter/foundation.dart';

import '../models/comment_model.dart';
import '../models/user_model.dart';
import 'mock_comments.dart';
import 'mock_users.dart';
import 'post_store.dart';

/// Reactive store for the authenticated user's profile.
///
/// Uses Flutter's built-in [ValueNotifier] — no third-party library needed.
/// [EditProfileScreen] writes here; [ProfileScreen] and [UploadScreen] read.
class UserStore {
  UserStore._();

  static final ValueNotifier<UserModel> profile =
      ValueNotifier<UserModel>(currentUser);

  /// Applies partial updates to the current user's profile.
  static void updateProfile({
    String? displayName,
    String? username,
    String? bio,
  }) {
    final current = profile.value;
    final updatedUser = UserModel(
      id: current.id,
      username: username ?? current.username,
      displayName: displayName ?? current.displayName,
      bio: bio ?? current.bio,
      avatarUrl: current.avatarUrl,
    );

    profile.value = updatedUser;

    // 1. Update mockUsers for Search
    final index = mockUsers.indexWhere((u) => u.id == current.id);
    if (index != -1) {
      mockUsers[index] = updatedUser;
    }

    // 2. Update Feed posts
    PostStore.posts.value = PostStore.posts.value.map((post) {
      if (post.user.id == current.id) {
        return post.copyWith(user: updatedUser);
      }
      return post;
    }).toList(growable: false);

    // 3. Update Comments (mock data source)
    for (final key in mockCommentsByPostId.keys) {
      final comments = mockCommentsByPostId[key]!;
      mockCommentsByPostId[key] = comments.map((comment) {
        if (comment.user.id == current.id) {
          return CommentModel(
            id: comment.id,
            user: updatedUser,
            content: comment.content,
            createdAt: comment.createdAt,
          );
        }
        return comment;
      }).toList();
    }
  }
}
