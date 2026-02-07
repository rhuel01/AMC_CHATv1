import 'package:flutter/material.dart'; 
import '../models/chat_message.dart'; 
import '../models/persona.dart';
import '../models/chat_session.dart';
import '../widgets/message_bubble.dart';
import '../widgets/input_bar.dart';
import '../services/gemini_service.dart';
import '../services/chat_history_service.dart';
import 'dart:ui';
import 'package:uuid/uuid.dart';

class ChatScreen extends StatefulWidget {
  final Persona persona;
  final String? sessionId;
  final String language;

  const ChatScreen({
    Key? key, 
    required this.persona, 
    this.sessionId,
    this.language = 'English'
  }) : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> messages = [];
  final ScrollController scrollController = ScrollController();
  final ChatHistoryService _historyService = ChatHistoryService();
  bool _isLoading = false;
  late String _currentSessionId;

  @override
  void initState() {
    super.initState();
    _currentSessionId = widget.sessionId ?? const Uuid().v4();
    if (widget.sessionId != null) {
      _loadSessionMessages();
    }
  }

  Future<void> _loadSessionMessages() async {
    final session = await _historyService.loadSessionById(_currentSessionId);
    if (session != null) {
      setState(() {
        messages.addAll(session.messages);
      });
      scrollToBottom();
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void addMessage(String text, String role) async {
    final message = ChatMessage(
      text: text,
      role: role,
      timestamp: DateTime.now(),
    );
    
    setState(() {
      messages.add(message);
    });
    
    final session = ChatSession(
      id: _currentSessionId,
      personaId: widget.persona.id,
      messages: messages,
      lastUpdatedAt: DateTime.now(),
    );
    await _historyService.saveSession(session);
    
    scrollToBottom();
  }

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> handleSend(String text) async {
    addMessage(text, "user");
    setState(() => _isLoading = true);

    try {
      final aiResponse = await GeminiService.sendMultiTurnMessage(
        messages,
        text,
        systemInstruction: "${widget.persona.systemPrompt}\n\nIMPORTANT: You must respond ONLY in ${widget.language} language.",
      );

      addMessage(aiResponse, "model");
    } catch (e) {
      addMessage('❌ Error: $e', "model");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final personaName = widget.persona.getName(widget.language);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: isDark ? Colors.white : const Color(0xFF5D4037), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: widget.persona.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: widget.persona.color.withOpacity(0.2)),
              ),
              child: Icon(widget.persona.icon, color: widget.persona.color, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  personaName,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF5D4037)),
                ),
                Text('Online Expert (${widget.language})', style: TextStyle(fontSize: 11, color: isDark ? Colors.grey[500] : Colors.brown.shade700)),
              ],
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          if (isDark)
            Positioned(
              top: -50,
              right: -50,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.persona.color.withOpacity(0.05),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),
          Column(
            children: [
              Expanded(
                child: messages.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: widget.persona.color.withOpacity(0.05),
                                border: Border.all(color: widget.persona.color.withOpacity(0.1)),
                              ),
                              child: Icon(widget.persona.icon, size: 48, color: widget.persona.color.withOpacity(0.4)),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              widget.language == 'Tagalog' ? 'Simulan ang chat sa $personaName' : 'Start your session with $personaName',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF5D4037)),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        controller: scrollController,
                        reverse: true,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          final msg = messages[messages.length - 1 - index];
                          return MessageBubble(message: msg, personaColor: widget.persona.color);
                        },
                      ),
              ),
              if (_isLoading)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.grey)),
                      const SizedBox(width: 10),
                      Text(widget.language == 'Tagalog' ? 'Nag-iisip...' : 'Thinking...', style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                    ],
                  ),
                ),
              Container(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF0D1117) : Colors.white,
                  border: Border.all(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)),
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                  boxShadow: isDark ? [] : [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -2))],
                ),
                child: SafeArea(top: false, child: InputBar(onSendMessage: handleSend, personaColor: widget.persona.color)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
