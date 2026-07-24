import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/navigation/app_routes.dart';
import '../../../features/chat/services/chat_store.dart';
import '../../../shared/data/mock_profile_stats.dart';
import '../../../shared/data/post_store.dart';
import '../../../shared/data/user_store.dart';
import '../../../shared/models/post_model.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/app_empty_state.dart';
import '../../../shared/widgets/user_avatar.dart';
import '../widgets/profile_stat.dart';

class ProfileScreen extends StatefulWidget {
  final UserModel? user;
  final bool showAppBar;

  const ProfileScreen({super.key, this.user, this.showAppBar = false});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;

  @override
  Widget build(BuildContext context) {
    // For own profile we listen to UserStore so edits reflect immediately.
    if (widget.user == null) {
      return ValueListenableBuilder<UserModel>(
        valueListenable: UserStore.profile,
        builder: (context, myUser, _) {
          return ValueListenableBuilder<List<PostModel>>(
            valueListenable: PostStore.posts,
            builder: (context, posts, _) {
              final userPosts = posts
                  .where((p) => p.user.id == myUser.id)
                  .toList(growable: false);
              return _buildScaffold(context, myUser, myUser, userPosts);
            },
          );
        },
      );
    }

    // Viewing another user's profile.
    return ValueListenableBuilder<UserModel>(
      valueListenable: UserStore.profile,
      builder: (context, myUser, _) {
        return ValueListenableBuilder<List<PostModel>>(
          valueListenable: PostStore.posts,
          builder: (context, posts, _) {
            final profileUser = widget.user!;
            final userPosts = posts
                .where((p) => p.user.id == profileUser.id)
                .toList(growable: false);
            return _buildScaffold(context, profileUser, myUser, userPosts);
          },
        );
      },
    );
  }

  Widget _buildScaffold(
    BuildContext context,
    UserModel profileUser,
    UserModel myUser,
    List<PostModel> userPosts,
  ) {
    final isCurrentUser = profileUser.id == myUser.id;
    final followerCount =
        mockFollowerCountsByUserId[profileUser.id] ?? 0;
    final followingCount =
        mockFollowingCountsByUserId[profileUser.id] ?? 0;

    final content = _ProfileContent(
      profileUser: profileUser,
      myUser: myUser,
      isCurrentUser: isCurrentUser,
      isFollowing: _isFollowing,
      userPosts: userPosts,
      followerCount: followerCount,
      followingCount: followingCount,
      showAppBar: widget.showAppBar,
      onFollowToggle: () => setState(() => _isFollowing = !_isFollowing),
      onEditProfile: () =>
          Navigator.pushNamed(context, AppRoutes.editProfile),
      onSettings: () =>
          Navigator.pushNamed(context, AppRoutes.settings),
      onMessage: () {
        final conv =
            ChatStore.getOrCreateConversation(profileUser);
        Navigator.pushNamed(context, AppRoutes.chatDetail,
            arguments: conv);
      },
    );

    if (!widget.showAppBar) {
      return SafeArea(child: content);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(profileUser.displayName),
        actions: isCurrentUser
            ? [
                IconButton(
                  icon: const Icon(Icons.settings_outlined),
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.settings),
                ),
              ]
            : null,
      ),
      body: content,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Profile content (scrollable body)
// ─────────────────────────────────────────────────────────────────────────────

class _ProfileContent extends StatelessWidget {
  final UserModel profileUser;
  final UserModel myUser;
  final bool isCurrentUser;
  final bool isFollowing;
  final List<PostModel> userPosts;
  final int followerCount;
  final int followingCount;
  final bool showAppBar;
  final VoidCallback onFollowToggle;
  final VoidCallback onEditProfile;
  final VoidCallback onSettings;
  final VoidCallback onMessage;

  const _ProfileContent({
    required this.profileUser,
    required this.myUser,
    required this.isCurrentUser,
    required this.isFollowing,
    required this.userPosts,
    required this.followerCount,
    required this.followingCount,
    required this.showAppBar,
    required this.onFollowToggle,
    required this.onEditProfile,
    required this.onSettings,
    required this.onMessage,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
            child: Column(
              children: [
                // Settings icon when in tab mode (own profile)
                if (isCurrentUser && !showAppBar)
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      icon: const Icon(Icons.settings_outlined,
                          color: AppColors.secondaryText),
                      onPressed: onSettings,
                    ),
                  ),

                UserAvatar(radius: 52, name: profileUser.displayName),

                const SizedBox(height: 16),

                Text(
                  profileUser.displayName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 4),

                Text(
                  '@${profileUser.username}',
                  style: const TextStyle(color: AppColors.secondaryText),
                ),

                const SizedBox(height: 12),

                Text(
                  profileUser.bio,
                  textAlign: TextAlign.center,
                  style: const TextStyle(height: 1.5),
                ),

                const SizedBox(height: 20),

                // Action buttons
                if (isCurrentUser)
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: onEditProfile,
                      child: const Text('Edit Profile'),
                    ),
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onFollowToggle,
                          style: isFollowing
                              ? OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                    color: AppColors.accent,
                                  ),
                                )
                              : null,
                          child: Text(isFollowing ? 'Following' : 'Follow'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: onMessage,
                          icon: const Icon(Icons.chat_bubble_outline,
                              size: 16),
                          label: const Text('Message'),
                        ),
                      ),
                    ],
                  ),

                const SizedBox(height: 24),

                // Stats row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ProfileStat(
                        count: '${userPosts.length}', label: 'Posts'),
                    ProfileStat(
                      count: _formatCount(followerCount),
                      label: 'Followers',
                    ),
                    ProfileStat(
                      count: _formatCount(followingCount),
                      label: 'Following',
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                const Divider(color: AppColors.border),
              ],
            ),
          ),
        ),

        // Posts grid
        if (userPosts.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: AppEmptyState(
              icon: Icons.grid_off_outlined,
              title: 'No posts yet',
              subtitle: 'Posts will appear here once shared.',
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.all(2),
            sliver: SliverGrid(
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) =>
                    _PostGridTile(post: userPosts[index]),
                childCount: userPosts.length,
              ),
            ),
          ),
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    }
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return '$count';
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Post grid tile
// ─────────────────────────────────────────────────────────────────────────────

class _PostGridTile extends StatelessWidget {
  final PostModel post;

  const _PostGridTile({required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.grey.shade900, const Color(0xFF101F05)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: Icon(
              post.hasVideo ? Icons.play_circle_fill : Icons.image_rounded,
              color: AppColors.accent,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}
