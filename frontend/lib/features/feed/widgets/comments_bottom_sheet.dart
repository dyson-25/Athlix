import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/data/mock_users.dart';
import '../../../shared/models/comment_model.dart';
import '../../../shared/models/post_model.dart';
import '../../../shared/data/post_store.dart';
import '../../../shared/widgets/comment_tile.dart';
import '../../../shared/widgets/loading_indicator.dart';
import '../services/feed_service.dart';

class CommentsBottomSheet extends StatefulWidget {
  final PostModel post;

  const CommentsBottomSheet({
    super.key,
    required this.post,
  });

  @override
  State<CommentsBottomSheet> createState() =>
      _CommentsBottomSheetState();
}

class _CommentsBottomSheetState
    extends State<CommentsBottomSheet> {
  final TextEditingController _commentController =
      TextEditingController();

  final List<CommentModel> _localComments = [];

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _addComment() {
    final text = _commentController.text.trim();

    if (text.isEmpty) {
      return;
    }

    final comment = CommentModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      user: currentUser,
      content: text,
      createdAt: DateTime.now(),
    );

    setState(() {
      _localComments.add(comment);
    });

    // Notify global state
    PostStore.addComment(widget.post.id, comment);

    _commentController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height:
          MediaQuery.of(context).size.height *
          0.72,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            const SizedBox(height: 12),

            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius:
                    BorderRadius.circular(999),
              ),
            ),

            Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                    20,
                    18,
                    20,
                    16,
                  ),
              child: Row(
                children: [
                  const Text(
                    'Comments',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),

                  const Spacer(),

                  // The header count should listen to PostStore for updates
                  ValueListenableBuilder<List<PostModel>>(
                    valueListenable: PostStore.posts,
                    builder: (context, posts, _) {
                      final updatedPost = posts.firstWhere(
                        (p) => p.id == widget.post.id,
                        orElse: () => widget.post,
                      );
                      return Text(
                        '${updatedPost.commentCount}',
                        style: const TextStyle(
                          color: AppColors.secondaryText,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const Divider(
              height: 1,
              color: AppColors.border,
            ),

            Expanded(
              child:
                  FutureBuilder<
                    List<CommentModel>
                  >(
                    future:
                        FeedService.fetchCommentsForPost(
                          widget.post.id,
                        ),
                    builder: (
                      context,
                      snapshot,
                    ) {
                      if (snapshot
                              .connectionState ==
                          ConnectionState
                              .waiting) {
                        return const LoadingIndicator();
                      }

                      if (snapshot.hasError) {
                        return const Center(
                          child: Text(
                            'Unable to load comments',
                          ),
                        );
                      }

                      final comments = [
                        ...(snapshot.data ??
                            <CommentModel>[]),
                        ..._localComments,
                      ];

                      if (comments
                          .isEmpty) {
                        return const Center(
                          child: Text(
                            'No comments yet',
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount:
                            comments.length,
                        itemBuilder: (
                          context,
                          index,
                        ) {
                          return CommentTile(
                            comment:
                                comments[index],
                            showDivider:
                                index <
                                comments.length -
                                    1,
                          );
                        },
                      );
                    },
                  ),
            ),

            Container(
              padding:
                  const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color:
                        AppColors.border,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller:
                          _commentController,
                      decoration:
                          const InputDecoration(
                            hintText:
                                'Add a comment...',
                          ),
                      onSubmitted: (_) =>
                          _addComment(),
                    ),
                  ),

                  IconButton(
                    onPressed:
                        _addComment,
                    icon: const Icon(
                      Icons.send,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}