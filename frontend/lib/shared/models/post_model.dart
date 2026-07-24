import 'user_model.dart';

class PostModel {
  final String id;
  final UserModel user;
  final String caption;
  final int likeCount;
  final int commentCount;
  final bool isLiked;
  final String? videoUrl;
  final List<String> tags;

  const PostModel({
    required this.id,
    required this.user,
    required this.caption,
    required this.likeCount,
    required this.commentCount,
    this.isLiked = false,
    this.videoUrl,
    this.tags = const <String>[],
  });

  bool get hasVideo => videoUrl != null && videoUrl!.isNotEmpty;

  PostModel copyWith({
    String? id,
    UserModel? user,
    String? caption,
    int? likeCount,
    int? commentCount,
    bool? isLiked,
    String? videoUrl,
    List<String>? tags,
  }) {
    return PostModel(
      id: id ?? this.id,
      user: user ?? this.user,
      caption: caption ?? this.caption,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      isLiked: isLiked ?? this.isLiked,
      videoUrl: videoUrl ?? this.videoUrl,
      tags: tags ?? this.tags,
    );
  }
}
