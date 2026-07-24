import 'message_model.dart';
import 'user_model.dart';

class ConversationModel {
  final String id;
  final UserModel participant;
  final List<MessageModel> messages;
  final bool isOnline;

  const ConversationModel({
    required this.id,
    required this.participant,
    required this.messages,
    this.isOnline = false,
  });

  MessageModel? get lastMessage =>
      messages.isEmpty ? null : messages.last;

  ConversationModel copyWith({List<MessageModel>? messages}) {
    return ConversationModel(
      id: id,
      participant: participant,
      messages: messages ?? this.messages,
      isOnline: isOnline,
    );
  }
}
