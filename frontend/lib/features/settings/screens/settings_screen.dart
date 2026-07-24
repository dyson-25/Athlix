import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/navigation/app_routes.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _privateAccount = false;
  bool _notifLikes = true;
  bool _notifComments = true;
  bool _notifFollows = true;
  bool _notifMessages = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          // ── Account ──────────────────────────────────────────────
          _SectionHeader('Account'),
          _SettingsTile(
            icon: Icons.person_outline,
            title: 'Edit Profile',
            onTap: () => Navigator.pushNamed(context, AppRoutes.editProfile),
          ),
          _SettingsTile(
            icon: Icons.lock_outline,
            title: 'Change Password',
            subtitle: 'Coming soon',
            onTap: () => _showComingSoon(context),
          ),
          _SettingsTile(
            icon: Icons.email_outlined,
            title: 'Email Address',
            subtitle: 'alex@athlix.app',
            onTap: () => _showComingSoon(context),
          ),
          _SettingsTile(
            icon: Icons.phone_outlined,
            title: 'Phone Number',
            subtitle: 'Not linked',
            onTap: () => _showComingSoon(context),
          ),

          // ── Privacy ──────────────────────────────────────────────
          _SectionHeader('Privacy'),
          _SettingsTile(
            icon: Icons.visibility_outlined,
            title: 'Private Account',
            subtitle: 'Only approved followers can see your posts',
            trailing: Switch(
              value: _privateAccount,
              onChanged: (v) => setState(() => _privateAccount = v),
              activeThumbColor: AppColors.accent,
            ),
          ),
          _SettingsTile(
            icon: Icons.block,
            title: 'Blocked Users',
            onTap: () => _showComingSoon(context),
          ),
          _SettingsTile(
            icon: Icons.remove_red_eye_outlined,
            title: 'Story Privacy',
            onTap: () => _showComingSoon(context),
          ),

          // ── Notifications ─────────────────────────────────────────
          _SectionHeader('Notifications'),
          _SettingsTile(
            icon: Icons.favorite_border,
            title: 'Likes',
            trailing: Switch(
              value: _notifLikes,
              onChanged: (v) => setState(() => _notifLikes = v),
              activeThumbColor: AppColors.accent,
            ),
          ),
          _SettingsTile(
            icon: Icons.comment_outlined,
            title: 'Comments',
            trailing: Switch(
              value: _notifComments,
              onChanged: (v) => setState(() => _notifComments = v),
              activeThumbColor: AppColors.accent,
            ),
          ),
          _SettingsTile(
            icon: Icons.person_add_outlined,
            title: 'New Followers',
            trailing: Switch(
              value: _notifFollows,
              onChanged: (v) => setState(() => _notifFollows = v),
              activeThumbColor: AppColors.accent,
            ),
          ),
          _SettingsTile(
            icon: Icons.chat_bubble_outline,
            title: 'Messages',
            trailing: Switch(
              value: _notifMessages,
              onChanged: (v) => setState(() => _notifMessages = v),
              activeThumbColor: AppColors.accent,
            ),
          ),

          // ── Support ──────────────────────────────────────────────
          _SectionHeader('Support'),
          _SettingsTile(
            icon: Icons.help_outline,
            title: 'Help Center',
            onTap: () => _showComingSoon(context),
          ),
          _SettingsTile(
            icon: Icons.info_outline,
            title: 'About Athlix',
            onTap: () => _showAbout(context),
          ),
          _SettingsTile(
            icon: Icons.star_outline,
            title: 'Rate the App',
            onTap: () => _showComingSoon(context),
          ),

          const SizedBox(height: 24),

          // ── Logout ───────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: OutlinedButton.icon(
              onPressed: () => _confirmLogout(context),
              icon: const Icon(Icons.logout, color: AppColors.error),
              label: const Text(
                'Log Out',
                style: TextStyle(color: AppColors.error),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.error),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Coming soon in the next release.')),
    );
  }

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Athlix',
      applicationVersion: '1.0.0-beta',
      applicationLegalese: '© 2026 Athlix. All rights reserved.',
      children: const [
        SizedBox(height: 12),
        Text(
          'Athlix is your premium fitness social platform. '
          'Share your journey, connect with athletes, and train together.',
        ),
      ],
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx, true);
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                (_) => false,
              );
            },
            child: const Text(
              'Log Out',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 4),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: AppColors.accent,
          fontWeight: FontWeight.w700,
          fontSize: 11,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.secondaryText, size: 22),
      title: Text(title),
      subtitle:
          subtitle != null ? Text(subtitle!, style: const TextStyle(color: AppColors.secondaryText, fontSize: 12)) : null,
      trailing: trailing ??
          (onTap != null
              ? const Icon(Icons.chevron_right, color: AppColors.secondaryText)
              : null),
      onTap: onTap,
    );
  }
}
