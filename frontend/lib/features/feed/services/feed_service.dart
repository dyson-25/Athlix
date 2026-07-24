import '../../../shared/data/mock_comments.dart';
import '../../../shared/data/mock_posts.dart';
import '../../../shared/models/comment_model.dart';
import '../../../shared/models/post_model.dart';

class FeedService {
  FeedService._();

  static Future<List<PostModel>> fetchPosts() async {
    await Future.delayed(const Duration(milliseconds: 350));

    return mockPosts
        .map(
          (post) => post.copyWith(
            commentCount:
                mockCommentsByPostId[post.id]?.length ?? post.commentCount,
          ),
        )
        .toList(growable: false);
  }

  static Future<List<CommentModel>> fetchCommentsForPost(String postId) async {
    await Future.delayed(const Duration(milliseconds: 200));

    return List<CommentModel>.from(
      mockCommentsByPostId[postId] ?? const <CommentModel>[],
      growable: false,
    );
  }
}
