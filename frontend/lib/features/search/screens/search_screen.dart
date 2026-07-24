import 'package:flutter/material.dart';

import '../../../core/navigation/app_routes.dart';
import '../../../shared/data/mock_users.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/app_empty_state.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../widgets/user_search_tile.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  late final List<UserModel> _allUsers;
  List<UserModel> _filteredUsers = const <UserModel>[];

  @override
  void initState() {
    super.initState();
    _allUsers = List<UserModel>.from(mockUsers, growable: false);
    _filteredUsers = List<UserModel>.from(_allUsers);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _searchUsers(String query) {
    final searchText = query.trim().toLowerCase();

    setState(() {
      if (searchText.isEmpty) {
        _filteredUsers = List<UserModel>.from(_allUsers);
        return;
      }

      _filteredUsers = _allUsers
          .where((user) {
            final displayName = user.displayName.toLowerCase();
            final username = user.username.toLowerCase();

            return displayName.contains(searchText) ||
                username.contains(searchText);
          })
          .toList(growable: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: CustomTextField(
              controller: _searchController,
              onChanged: _searchUsers,
              hintText: 'Search athletes',
              prefixIcon: const Icon(Icons.search),
            ),
          ),
          Expanded(
            child: _filteredUsers.isEmpty
                ? const AppEmptyState(
                    icon: Icons.search_off,
                    title: 'No athletes found',
                    subtitle: 'Try searching for a different name or handle.',
                  )
                : ListView.builder(
                    itemCount: _filteredUsers.length,
                    itemBuilder: (context, index) {
                      return UserSearchTile(
                        user: _filteredUsers[index],
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.profile,
                            arguments: _filteredUsers[index],
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
