import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_session.dart';
import '../models/chat_message.dart';

class ChatHistoryService {
  static const String _sessionsKey = 'chat_sessions_v2'; // New key to avoid conflicts
  static final ChatHistoryService _instance = ChatHistoryService._internal();
  factory ChatHistoryService() => _instance;
  ChatHistoryService._internal();

  Future<void> saveSession(ChatSession session) async {
    final prefs = await SharedPreferences.getInstance();
    final allSessions = await loadAllSessions();
    
    final index = allSessions.indexWhere((s) => s.id == session.id);
    if (index != -1) {
      allSessions[index] = session;
    } else {
      allSessions.add(session);
    }

    final sessionsJson = allSessions.map((s) => jsonEncode(s.toJson())).toList();
    await prefs.setStringList(_sessionsKey, sessionsJson);
  }

  Future<List<ChatSession>> loadAllSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final sessionsJson = prefs.getStringList(_sessionsKey) ?? [];
    return sessionsJson.map((json) {
      try {
        return ChatSession.fromJson(jsonDecode(json));
      } catch (e) {
        return null; 
      }
    }).whereType<ChatSession>().toList();
  }

  Future<ChatSession?> loadSessionById(String id) async {
    final allSessions = await loadAllSessions();
    try {
      return allSessions.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> deleteSession(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final allSessions = await loadAllSessions();
    allSessions.removeWhere((s) => s.id == id);
    final sessionsJson = allSessions.map((s) => jsonEncode(s.toJson())).toList();
    await prefs.setStringList(_sessionsKey, sessionsJson);
  }
}
