import 'dart:convert'; 
import 'package:http/http.dart' as http; 
import '../models/chat_message.dart'; 
 
class GeminiService { 
  static const String apiKey = 'AIzaSyD6HYxIkfec0_ihXSh4bT_it3b8fpT8ozU';  // ← ADD YOUR API KEY HERE
  static const String apiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-lite:generateContent';

  // Convert messages to Gemini format
  static List<Map<String, dynamic>> _formatMessages(
    List<ChatMessage> messages,
  ) {
    return messages.map((msg) {
      return {
        'role': msg.role,
        'parts': [{'text': msg.text}],
      };
    }).toList();
  }

  // Send message with system instruction (persona)
  static Future<String> sendMultiTurnMessage(
    List<ChatMessage> conversationHistory,
    String newUserMessage,
    {String? systemInstruction}  // Optional system prompt for persona
  ) async {
    try {
      final formattedMessages = _formatMessages(conversationHistory);

      // Build request body
      final Map<String, dynamic> requestBody = {
        'contents': formattedMessages,
        'generationConfig': {
          'temperature': 0.7,
          'topK': 40,
          'topP': 0.95,
          'maxOutputTokens': 20,
        },
      };

      // Add system instruction if provided
      if (systemInstruction != null && systemInstruction.isNotEmpty) {
        requestBody['systemInstruction'] = {
          'parts': [
            {'text': systemInstruction}
          ]
        };
      }

      final response = await http.post(
        Uri.parse('$apiUrl?key=$apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['candidates'][0]['content']['parts'][0]['text'];
      } else {
        return 'Error: ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      return 'Network Error: $e';
    }
  }
}