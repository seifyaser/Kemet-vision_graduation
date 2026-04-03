import 'package:flutter/material.dart';
import 'package:kemetvision/features/Chat/domain/entities/chat_message.dart';
import 'package:kemetvision/features/Chat/presentation/widgets/ChatBubble.dart';
import 'package:kemetvision/features/Chat/presentation/widgets/NewSessionBadge.dart';

class ChatMessagesList extends StatelessWidget {
  final ScrollController scrollController;
  final List<ChatMessage> messages;

  const ChatMessagesList({
    super.key,
    required this.scrollController,
    required this.messages,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        controller: scrollController,
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: messages.length + 1, // +1 for session badge
        itemBuilder: (context, index) {
          if (index == 0) return const NewSessionBadge();
          final msg = messages[index - 1];
          return ChatBubble(
            message: msg.text,
            isUser: msg.isUser,
            timestamp: msg.timestamp,
            isTyping: msg.isTyping,
            imagePath: msg.imagePath,
          );
        },
      ),
    );
  }
}
