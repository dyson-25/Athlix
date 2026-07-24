import 'package:flutter/foundation.dart';

import '../../../shared/data/mock_chats.dart';
import '../../../shared/data/mock_users.dart';
import '../../../shared/models/conversation_model.dart';
import '../../../shared/models/message_model.dart';
import '../../../shared/models/user_model.dart';

/// In-memory chat store backed by [ValueNotifier].
class ChatStore {
  ChatStore._();

  static final ValueNotifier<List<ConversationModel>> conversations =
      ValueNotifier<List<ConversationModel>>(
    List<ConversationModel>.from(mockConversations),
  );

  /// Appends a new message from the current user to [conversationId].
  static void sendMessage(String conversationId, String content) {
    final message = MessageModel(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      senderId: currentUser.id,
      content: content,
      createdAt: DateTime.now(),
      isRead: false,
    );

    conversations.value = conversations.value.map((conv) {
      if (conv.id != conversationId) return conv;
      return conv.copyWith(messages: [...conv.messages, message]);
    }).toList(growable: false);
  }

  /// Returns an existing conversation with [user], or creates one.
  static ConversationModel getOrCreateConversation(UserModel user) {
    final existing = conversations.value
        .where((c) => c.participant.id == user.id)
        .firstOrNull;

    if (existing != null) return existing;

    final newConv = ConversationModel(
      id: 'conv_${DateTime.now().millisecondsSinceEpoch}',
      participant: user,
      messages: const <MessageModel>[],
      isOnline: false,
    );

    conversations.value = [newConv, ...conversations.value];
    return newConv;
  }
}
