import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/navigation/app_routes.dart';
import '../../../shared/models/conversation_model.dart';
import '../../../shared/widgets/app_empty_state.dart';
import '../services/chat_store.dart';
import '../widgets/conversation_tile.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        centerTitle: false,
      ),
      body: ValueListenableBuilder<List<ConversationModel>>(
        valueListenable: ChatStore.conversations,
        builder: (context, conversations, _) {
          if (conversations.isEmpty) {
            return const AppEmptyState(
              icon: Icons.chat_bubble_outline,
              title: 'No messages yet',
              subtitle:
                  'Message athletes you follow to start a conversation.',
            );
          }

          return ListView.separated(
            itemCount: conversations.length,
            separatorBuilder: (context, index) =>
                const Divider(height: 1, color: AppColors.border),
            itemBuilder: (context, index) {
              final conversation = conversations[index];
              return ConversationTile(
                conversation: conversation,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.chatDetail,
                  arguments: conversation,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
