import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class UserAvatar extends StatelessWidget {
  final double radius;
  final String? name;

  const UserAvatar({super.key, this.radius = 40,this.name});

  @override
  Widget build(BuildContext context) {
    final avatarSize = radius * 2;

    return Container(
      width: avatarSize,
      height: avatarSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border),
      ),
      child: ClipOval(
        child: _AvatarFallback(radius: radius, name: name),
      ),
    );
  }
}

class _AvatarFallback extends StatelessWidget {
  final double radius;
  final String? name;

  const _AvatarFallback({required this.radius, required this.name});

  @override
  Widget build(BuildContext context) {
    final initials = _buildInitials(name);

    return Container(
      color: AppColors.accent,
      alignment: Alignment.center,
      child: initials.isEmpty
          ? Icon(Icons.person, size: radius, color: Colors.black)
          : Text(
              initials,
              style: TextStyle(
                color: Colors.black,
                fontSize: radius * 0.55,
                fontWeight: FontWeight.w700,
              ),
            ),
    );
  }

  String _buildInitials(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '';
    }

    final parts = value
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .toList();

    return parts.map((part) => part[0].toUpperCase()).join();
  }
}
