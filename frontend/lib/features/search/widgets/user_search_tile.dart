import 'package:flutter/material.dart';

import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/user_avatar.dart';

class UserSearchTile extends StatelessWidget {
  final UserModel user;
  final VoidCallback onTap;

  const UserSearchTile({super.key, required this.user, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: UserAvatar(radius: 20, name: user.displayName),
      title: Text(user.displayName),
      subtitle: Text(
        '@${user.username} • ${user.bio}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: onTap,
    );
  }
}
