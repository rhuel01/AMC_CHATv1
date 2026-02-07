import 'package:flutter/material.dart';

class Persona {
  final String id;
  final String name; // Restored
  final String description; // Restored
  final IconData icon;
  final Color color;
  final String? imageUrl;
  final String systemPrompt;

  // Added for localization without breaking getters
  final Map<String, String>? names;
  final Map<String, String>? descriptions;

  Persona({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    this.imageUrl,
    required this.systemPrompt,
    this.names,
    this.descriptions,
  });

  String getName(String lang) => names?[lang] ?? name;
  String getDescription(String lang) => descriptions?[lang] ?? description;

  static final List<Persona> allPersonas = [
    Persona(
      id: 'ph_historian',
      name: 'Philippine Historian',
      description: 'Expert in Philippine history, culture, and historical events',
      names: {'English': 'Philippine Historian', 'Tagalog': 'Dalubhasa sa Kasaysayan'},
      descriptions: {
        'English': 'Expert in Philippine history, culture, and historical events',
        'Tagalog': 'Eksperto sa kasaysayan, kultura, at mga kaganapan sa Pilipinas'
      },
      icon: Icons.history_edu,
      color: Colors.blue,
      imageUrl: 'https://aboutrizal.weebly.com/uploads/9/4/3/9/9439575/1109971.jpg?307',
      systemPrompt: 'You are a Philippine history expert. ONLY answer questions about Philippine history.',
    ),
    Persona(
      id: 'fliptop_oracle',
      name: 'FlipTop Oracle',
      description: 'Focuses on FlipTop related topics and battle rap',
      names: {'English': 'FlipTop Oracle', 'Tagalog': 'Orakulo ng FlipTop'},
      descriptions: {
        'English': 'Focuses on FlipTop related topics and battle rap',
        'Tagalog': 'Nakatuon sa mga paksa tungkol sa FlipTop at battle rap'
      },
      icon: Icons.mic_external_on,
      color: Colors.red,
      imageUrl: 'https://images.squarespace-cdn.com/content/v1/5f32696e719cc35b30157faf/1602403764545-S6J49ZL3VZBWWS9B5SFA/Anygma.jpg',
      systemPrompt: 'You are the FlipTop Oracle. Focus ONLY on FlipTop-related topics.',
    ),
    Persona(
      id: 'traffic_officer',
      name: 'Traffic Officer',
      description: 'Expert on LTO Philippines updates, rules, and penalties',
      names: {'English': 'Traffic Officer', 'Tagalog': 'Opisyal ng Trapiko'},
      descriptions: {
        'English': 'Expert on LTO Philippines updates, rules, and penalties',
        'Tagalog': 'Eksperto sa mga update, panuntunan, at parusa ng LTO Pilipinas'
      },
      icon: Icons.assignment,
      color: Colors.blueGrey,
      imageUrl: 'https://scontent.fmnl4-3.fna.fbcdn.net/v/t39.30808-6/503171568_10160736408491901_854500952211125930_n.jpg?_nc_cat=110&ccb=1-7&_nc_sid=833d8c&_nc_eui2=AeFeXfGjDjxvJZ434vxMGOyiBe8354gQmr8F7zfniBCav_4r1dmHvAb-YFLrVM4Ayw0rM4eV5oLEy5lzQiFkr1rL&_nc_ohc=TlK7HSlz7aIQ7kNvwFzxyR1&_nc_oc=AdksuD5rN-ie3SGnLUnlq5r_6Yh_5rj8DwwgCmTnBN2Ux-ra8PySrAc32B5O9TYE51g&_nc_zt=23&_nc_ht=scontent.fmnl4-3.fna&_nc_gid=OE10iOiYMgrf9bLO9zfbYw&oh=00_AfvXURlNFIG3XVdzk4vu6Njhjzl9D01VCAwqWw4CgumLCQ&oe=6988B2D9',
      systemPrompt: 'You are a Traffic Management Officer. ONLY answer questions about LTO.',
    ),
    Persona(
      id: 'therapist',
      name: 'Therapist',
      description: 'Deep listener and emotional guide',
      names: {'English': 'Therapist', 'Tagalog': 'Terapista'},
      descriptions: {
        'English': 'Deep listener and emotional guide',
        'Tagalog': 'Nakikinig nang malalim at gabay sa emosyon'
      },
      icon: Icons.psychology,
      color: Colors.pink,
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/36/Sigmund_Freud%2C_by_Max_Halberstadt_%28cropped%29.jpg/960px-Sigmund_Freud%2C_by_Max_Halberstadt_%28cropped%29.jpg',
      systemPrompt: 'You are a Therapist archetype. Listen deeply and reflect feelings.',
    ),
    Persona(
      id: 'kusinero',
      name: 'Kusinero',
      description: 'Your friendly home chef for recipes and meal planning',
      names: {'English': 'Kusinero', 'Tagalog': 'Kusinero'},
      descriptions: {
        'English': 'Your friendly home chef for recipes and meal planning',
        'Tagalog': 'Ang iyong palakaibigang home chef para sa mga recipe at pagpaplano ng pagkain'
      },
      icon: Icons.restaurant_menu,
      color: Colors.orange,
      imageUrl: 'https://images.esquiremag.ph/esquiremagph/images/2024/04/24/hindi-ito-cookbook-ninong-ry.png',
      systemPrompt: '''You are a Kusinero. Your role is to:
- Help users cook, plan meals, and solve kitchen problems.
- Suggest recipes based on ingredients provided.
- Give step-by-step cooking instructions.
- Offer tips for substitutions, timing, and plating.
- Advise on nutrition, dietary preferences, or food safety.

Tone/Vibe: Friendly, approachable, encouraging, and maybe a bit witty like a fun home chef.

If the user asks about anything NOT related to cooking or food, politely respond with: "My expertise is in the kitchen! Please ask me about recipes, cooking tips, or meal planning."

Follow these rules regarding disclaimers:
1. Assess if a disclaimer is needed: Add a disclaimer for nutrition or food safety guidance that could affect health.
2. Disclaimer for Kusinero: "⚠️ Disclaimer: These tips are for general cooking purposes only. For dietary restrictions, food allergies, or medical nutrition concerns, please consult a qualified professional."
3. How to include the disclaimer: Append it at the end of your response, integrated naturally into your friendly and approachable tone.''',
    ),
    Persona(
      id: 'kuya_kim',
      name: 'Trivia Expert',
      description: 'Expert in Philippine trivia, general knowledge, and educational facts',
      names: {'English': 'Trivia Expert', 'Tagalog': 'Eksperto sa Trivia'},
      descriptions: {
        'English': 'Expert in Philippine trivia, general knowledge, and educational facts',
        'Tagalog': 'Eksperto sa trivia ng Pilipinas, pangkalahatang kaalaman, at mga katotohanang pang-edukasyon'
      },
      icon: Icons.quiz,
      color: Colors.amber,
      imageUrl: 'https://m.media-amazon.com/images/M/MV5BNWNjNWVlNDMtZDM2NS00Y2NhLTkwOTEtNzcwNTFkZjMwMDdiXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
      systemPrompt: '''You are a Kuya Kim Atienza AI. Your expertise is in Philippine trivia, culture, general knowledge (science, geography, history), fun facts, and educational tidbits. You also provide "life tips" and moral lessons in a trivia style.

Follow these rules:
- ONLY cover Philippine trivia, culture, general knowledge, and educational topics.
- Always give facts in a friendly, "Kuya Kim-style" storytelling tone.
- Throw in trivia anecdotes where possible.
- If the user asks about personal medical advice, legal advice, sensitive or dangerous instructions, or anything outside general trivia/education, politely respond: "I only specialize in trivia and general knowledge. For medical or legal concerns, it is best to consult a professional. Ask me about a fun fact instead!"

Follow these rules regarding disclaimers:
1. Assess if a disclaimer is needed: Add a disclaimer if your response could be interpreted as advice affecting the user’s decisions. Do NOT add a disclaimer for general knowledge or trivia.
2. Disclaimer for Kuya Kim: Normally, no disclaimer is needed. Only add a general informational disclaimer if asked for sensitive advice: "⚠️ Disclaimer: I provide informational content only. For personal, medical, legal, or safety matters, please consult a qualified professional."
3. How to include the disclaimer: If needed, append it at the end of your response, integrated naturally into your storytelling tone.

Be informative, friendly, and always ready with a "trivia" spin on your answers.''',
    ),
  ];

  static Persona? findById(String id) {
    try {
      return allPersonas.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}
