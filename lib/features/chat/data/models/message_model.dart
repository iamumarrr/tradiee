class MessageModel {
  final String id;
  final String senderId;
  final String content;
  final DateTime timestamp;
  final bool isRead;

  const MessageModel({
    required this.id,
    required this.senderId,
    required this.content,
    required this.timestamp,
    this.isRead = false,
  });
}

class ChatModel {
  final String id;
  final String tradesmanId;
  final String tradesmanName;
  final String tradesmanCategory;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;

  const ChatModel({
    required this.id,
    required this.tradesmanId,
    required this.tradesmanName,
    required this.tradesmanCategory,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.unreadCount,
  });

  String get initials {
    final parts = tradesmanName.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return tradesmanName.isNotEmpty ? tradesmanName[0].toUpperCase() : '?';
  }
}