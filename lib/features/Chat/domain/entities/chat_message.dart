class ChatMessage {
  final String text;
  final bool isUser;
  final String? timestamp;
  final bool isTyping;
  final String? imagePath;

  const ChatMessage({
    required this.text,
    required this.isUser,
    this.timestamp,
    this.isTyping = false,
    this.imagePath,
  });
}
