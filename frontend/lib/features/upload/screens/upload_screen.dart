import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/data/mock_users.dart';
import '../../../shared/data/post_store.dart';
import '../../../shared/models/post_model.dart';
import '../../../shared/widgets/primary_button.dart';

class UploadScreen extends StatefulWidget {
  /// Called after a successful upload so the shell can switch to the feed tab.
  final VoidCallback? onPostUploaded;

  const UploadScreen({super.key, this.onPostUploaded});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final TextEditingController _captionController = TextEditingController();
  final TextEditingController _tagsController = TextEditingController();

  bool _isUploading = false;

  @override
  void dispose() {
    _captionController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  /// Parses raw tag input into a list of normalised hashtag strings.
  ///
  /// Accepts space-separated tokens.  Tokens not already prefixed with `#`
  /// get one added automatically so users can type either `fitness` or
  /// `#fitness`.
  List<String> _parseTags(String input) {
    return input
        .trim()
        .split(RegExp(r'\s+'))
        .where((t) => t.isNotEmpty)
        .map((t) => t.startsWith('#') ? t : '#$t')
        .toList(growable: false);
  }

  Future<void> _uploadPost() async {
    final caption = _captionController.text.trim();

    if (caption.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a caption')),
      );
      return;
    }

    setState(() => _isUploading = true);

    // Simulate a brief network delay so the upload feels real.
    await Future<void>.delayed(const Duration(milliseconds: 800));

    if (!mounted) return;

    final tags = _parseTags(_tagsController.text);

    final newPost = PostModel(
      id: 'post_${DateTime.now().millisecondsSinceEpoch}',
      user: currentUser,
      caption: caption,
      likeCount: 0,
      commentCount: 0,
      tags: tags,
    );

    // Inject the new post at the top of the live feed.
    PostStore.addPost(newPost);

    setState(() => _isUploading = false);

    _captionController.clear();
    _tagsController.clear();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Post uploaded! ✓')),
    );

    // Switch to the Feed tab.
    widget.onPostUploaded?.call();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create Post',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 24),

            // Media placeholder
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.video_library_outlined,
                    size: 60,
                    color: AppColors.secondaryText,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Video picker coming soon',
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Caption field
            TextField(
              controller: _captionController,
              maxLines: 4,
              maxLength: 280,
              decoration: const InputDecoration(
                labelText: 'Caption',
                hintText: 'Describe your workout…',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Tags field
            TextField(
              controller: _tagsController,
              decoration: const InputDecoration(
                labelText: 'Tags (optional)',
                hintText: '#fitness #gym #running',
                border: OutlineInputBorder(),
                helperText: 'Space-separated hashtags',
              ),
              textInputAction: TextInputAction.done,
            ),

            const SizedBox(height: 28),

            _isUploading
                ? const Center(
                    child: CircularProgressIndicator(color: AppColors.accent),
                  )
                : PrimaryButton(
                    text: 'Upload Post',
                    onPressed: _uploadPost,
                  ),
          ],
        ),
      ),
    );
  }
}