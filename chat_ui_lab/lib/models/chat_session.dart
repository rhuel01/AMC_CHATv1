import 'chat_message.dart';

class ChatSession {
  final String id;
  final String personaId;
  final List<ChatMessage> messages;
  final DateTime lastUpdatedAt;

  ChatSession({
    required this.id,
    required this.personaId,
    required this.messages,
    required this.lastUpdatedAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'personaId': personaId,
        'messages': messages.map((m) => m.toJson()).toList(),
        'lastUpdatedAt': lastUpdatedAt.toIso8601String(),
      };

  factory ChatSession.fromJson(Map<String, dynamic> json) => ChatSession(
        id: json['id'],
        personaId: json['personaId'],
        messages: (json['messages'] as List)
            .map((m) => ChatMessage.fromJson(m))
            .toList(),
        lastUpdatedAt: DateTime.parse(json['lastUpdatedAt']),
      );
}
