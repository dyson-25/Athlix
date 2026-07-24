import '../models/conversation_model.dart';
import '../models/message_model.dart';
import 'mock_users.dart';

final mockConversations = <ConversationModel>[
  ConversationModel(
    id: 'conv_1',
    participant: coachMila,
    isOnline: true,
    messages: [
      MessageModel(
        id: 'msg_1',
        senderId: 'user_1',
        content: 'Hey! Great session today — those split squats looked solid.',
        createdAt: DateTime(2026, 6, 25, 5, 0),
        isRead: true,
      ),
      MessageModel(
        id: 'msg_2',
        senderId: 'user_0',
        content: 'Thanks coach! Really felt it working.',
        createdAt: DateTime(2026, 6, 25, 5, 2),
        isRead: true,
      ),
      MessageModel(
        id: 'msg_3',
        senderId: 'user_1',
        content: 'Next time slow the descent even more. 3 seconds down.',
        createdAt: DateTime(2026, 6, 25, 5, 5),
        isRead: false,
      ),
    ],
  ),
  ConversationModel(
    id: 'conv_2',
    participant: kaiRunner,
    isOnline: false,
    messages: [
      MessageModel(
        id: 'msg_4',
        senderId: 'user_0',
        content: 'Those hill repeats looked brutal! What route was that?',
        createdAt: DateTime(2026, 6, 24, 7, 30),
        isRead: true,
      ),
      MessageModel(
        id: 'msg_5',
        senderId: 'user_2',
        content: 'Griffith Park trail — 400m repeats x6. Come join next time!',
        createdAt: DateTime(2026, 6, 24, 8, 15),
        isRead: true,
      ),
    ],
  ),
  ConversationModel(
    id: 'conv_3',
    participant: marcoIron,
    isOnline: true,
    messages: [
      MessageModel(
        id: 'msg_6',
        senderId: 'user_4',
        content: 'Bro that bench technique video was 🔥',
        createdAt: DateTime(2026, 6, 23, 20, 45),
        isRead: true,
      ),
      MessageModel(
        id: 'msg_7',
        senderId: 'user_0',
        content: 'Appreciate it! Working on the descent phase still.',
        createdAt: DateTime(2026, 6, 23, 21, 0),
        isRead: true,
      ),
      MessageModel(
        id: 'msg_8',
        senderId: 'user_4',
        content: 'Try pausing at chest for a full second. Game changer.',
        createdAt: DateTime(2026, 6, 23, 21, 10),
        isRead: true,
      ),
    ],
  ),
  ConversationModel(
    id: 'conv_4',
    participant: novaLifts,
    isOnline: false,
    messages: [
      MessageModel(
        id: 'msg_9',
        senderId: 'user_3',
        content: 'Your push session clip inspired my workout today!',
        createdAt: DateTime(2026, 6, 22, 14, 20),
        isRead: true,
      ),
      MessageModel(
        id: 'msg_10',
        senderId: 'user_0',
        content: 'That means a lot, keep crushing it! 💪',
        createdAt: DateTime(2026, 6, 22, 14, 35),
        isRead: true,
      ),
    ],
  ),
];
