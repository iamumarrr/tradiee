import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/message_model.dart';

class ChatState {
  final List<ChatModel> chats;
  final Map<String, List<MessageModel>> messages;

  const ChatState({this.chats = const [], this.messages = const {}});

  ChatState copyWith({List<ChatModel>? chats, Map<String, List<MessageModel>>? messages}) =>
      ChatState(chats: chats ?? this.chats, messages: messages ?? this.messages);
}

class ChatNotifier extends StateNotifier<ChatState> {
  ChatNotifier() : super(const ChatState()) {
    _loadMock();
  }

  void _loadMock() {
    final now = DateTime.now();
    final chats = [
      ChatModel(
        id: 'c1',
        tradesmanId: 't1',
        tradesmanName: 'John Smith',
        tradesmanCategory: 'Electrician',
        lastMessage: 'I can be there at 9am tomorrow.',
        lastMessageTime: now.subtract(const Duration(minutes: 30)),
        unreadCount: 1,
      ),
      ChatModel(
        id: 'c2',
        tradesmanId: 't2',
        tradesmanName: 'Mike Johnson',
        tradesmanCategory: 'Plumber',
        lastMessage: 'Job done! Let me know if anything else comes up.',
        lastMessageTime: now.subtract(const Duration(hours: 2)),
        unreadCount: 0,
      ),
    ];

    final messages = {
      'c1': [
        MessageModel(id: 'm1', senderId: 'u1', content: 'Hi John, can you check my switchboard?', timestamp: now.subtract(const Duration(hours: 1))),
        MessageModel(id: 'm2', senderId: 't1', content: 'Sure! What seems to be the issue?', timestamp: now.subtract(const Duration(minutes: 55))),
        MessageModel(id: 'm3', senderId: 'u1', content: 'It keeps tripping when I use the microwave.', timestamp: now.subtract(const Duration(minutes: 50))),
        MessageModel(id: 'm4', senderId: 't1', content: 'I can be there at 9am tomorrow.', timestamp: now.subtract(const Duration(minutes: 30))),
      ],
      'c2': [
        MessageModel(id: 'm5', senderId: 'u1', content: 'Hey Mike, the tap is fixed now?', timestamp: now.subtract(const Duration(hours: 3))),
        MessageModel(id: 'm6', senderId: 't2', content: 'Job done! Let me know if anything else comes up.', timestamp: now.subtract(const Duration(hours: 2))),
      ],
    };

    state = state.copyWith(chats: chats, messages: messages);
  }

  void sendMessage(String chatId, String senderId, String content) {
    final existing = state.messages[chatId] ?? [];
    final msg = MessageModel(
      id: 'm_${DateTime.now().millisecondsSinceEpoch}',
      senderId: senderId,
      content: content,
      timestamp: DateTime.now(),
    );
    final updated = Map<String, List<MessageModel>>.from(state.messages);
    updated[chatId] = [...existing, msg];

    final updatedChats = state.chats.map((c) {
      if (c.id == chatId) {
        return ChatModel(
          id: c.id,
          tradesmanId: c.tradesmanId,
          tradesmanName: c.tradesmanName,
          tradesmanCategory: c.tradesmanCategory,
          lastMessage: content,
          lastMessageTime: DateTime.now(),
          unreadCount: 0,
        );
      }
      return c;
    }).toList();

    state = state.copyWith(messages: updated, chats: updatedChats);
  }

  String startChat(String tradesmanId, String tradesmanName, String tradesmanCategory) {
    final existing = state.chats.where((c) => c.tradesmanId == tradesmanId).toList();
    if (existing.isNotEmpty) return existing.first.id;

    final chatId = 'c_$tradesmanId';
    final newChat = ChatModel(
      id: chatId,
      tradesmanId: tradesmanId,
      tradesmanName: tradesmanName,
      tradesmanCategory: tradesmanCategory,
      lastMessage: '',
      lastMessageTime: DateTime.now(),
      unreadCount: 0,
    );
    state = state.copyWith(chats: [...state.chats, newChat]);
    return chatId;
  }
}

final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>(
  (ref) => ChatNotifier(),
);
