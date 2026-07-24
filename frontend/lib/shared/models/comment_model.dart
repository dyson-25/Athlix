import 'user_model.dart';

class CommentModel {
  final String id;
  final UserModel user;
  final String content;
  final DateTime createdAt;

  const CommentModel({
    required this.id,
    required this.user,
    required this.content,
    required this.createdAt,
  });
}
