import 'package:flutter/material.dart';
import '../models/persona.dart';
import '../models/chat_session.dart';
import '../models/chat_message.dart'; // Added missing import
import '../services/chat_history_service.dart';
import 'chat_screen.dart';
import 'dart:ui';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  _HistoryScreenState createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final ChatHistoryService _historyService = ChatHistoryService();
  List<ChatSession> _sessions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    setState(() => _isLoading = true);
    final sessions = await _historyService.loadAllSessions();
    sessions.sort((a, b) => b.lastUpdatedAt.compareTo(a.lastUpdatedAt));
    setState(() {
      _sessions = sessions;
      _isLoading = false;
    });
  }

  String _formatDateTime(DateTime dt) {
    final now = DateTime.now();
    if (dt.day == now.day && dt.month == now.month && dt.year == now.year) {
      return "Today ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    }
    return "${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
  }

  Future<void> _deleteSession(String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF161B22),
        title: const Text('Delete Chat?', style: TextStyle(color: Colors.white)),
        content: const Text('This conversation will be permanently deleted.', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _historyService.deleteSession(id);
      _loadHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF090C10),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Chat History', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF12D8B0)))
          : _sessions.isEmpty
              ? Center(child: Text('No conversations yet', style: TextStyle(color: Colors.grey[500])))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  itemCount: _sessions.length,
                  itemBuilder: (context, index) {
                    final session = _sessions[index];
                    final persona = Persona.findById(session.personaId);
                    if (persona == null) return const SizedBox.shrink();

                    String title = "New Conversation";
                    if (session.messages.isNotEmpty) {
                      final firstUserMsg = session.messages.firstWhere(
                        (m) => m.role == "user",
                        orElse: () => session.messages.first,
                      );
                      title = firstUserMsg.text;
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildHistoryItem(context, session: session, persona: persona, title: title, time: _formatDateTime(session.lastUpdatedAt)),
                    );
                  },
                ),
    );
  }

  Widget _buildHistoryItem(BuildContext context, {required ChatSession session, required Persona persona, required String title, required String time}) {
    return Container(
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(0.06))),
      child: ListTile(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ChatScreen(persona: persona, sessionId: session.id))).then((_) => _loadHistory()),
        onLongPress: () => _deleteSession(session.id),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: persona.color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(persona.icon, color: persona.color, size: 20),
        ),
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
        subtitle: Text("${persona.name} • $time", style: TextStyle(color: Colors.grey[600], fontSize: 11)),
        trailing: Icon(Icons.arrow_forward_ios_rounded, color: Colors.white.withOpacity(0.1), size: 12),
      ),
    );
  }
}
