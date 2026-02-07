import 'package:flutter/material.dart';
import '../models/persona.dart';
import '../main.dart';
import 'chat_screen.dart';
import 'history_screen.dart';
import 'dart:ui';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final Map<String, Map<String, String>> _localizedValues = const {
    'English': {
      'title': 'Digital Experts',
      'subtitle': 'Pick Your Expert Buddy',
      'menu': 'Menu',
      'history': 'History',
      'theme': 'Switch Theme',
      'language': 'Language',
      'about': 'About',
      'about_title': 'About System',
      'about_body': 'Digital Experts AI System\n\nCreated by: [Your Name]\n\nA personalized AI companion system.',
      'close': 'Close',
      'select_lang': 'Select Language',
    },
    'Tagalog': {
      'title': 'Mga Dalubhasa',
      'subtitle': 'Pumili ng iyong makakasama',
      'menu': 'Menu',
      'history': 'Kasaysayan',
      'theme': 'Palitan ang Tema',
      'language': 'Wika',
      'about': 'Tungkol sa amin',
      'about_title': 'Tungkol sa Sistema',
      'about_body': 'Digital Experts AI System\n\nGinawa ni: [Your Name]\n\nIsang personalized na AI companion system.',
      'close': 'Isara',
      'select_lang': 'Pumili ng Wika',
    },
  };

  String _t(BuildContext context, String key) {
    final lang = ChatApp.of(context).language;
    return _localizedValues[lang]?[key] ?? key;
  }

  void _showLanguageSelector(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_t(context, 'select_lang')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ['English', 'Tagalog'].map((lang) {
            return ListTile(
              title: Text(lang),
              onTap: () {
                ChatApp.of(context).setLanguage(lang);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_t(context, 'about_title')),
        content: Text(_t(context, 'about_body')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(_t(context, 'close')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentLang = ChatApp.of(context).language;

    return Scaffold(
      drawer: Drawer(
        backgroundColor: isDark ? const Color(0xFF0D1117) : Colors.white,
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: isDark ? const Color(0xFF161B22) : const Color(0xFFF4F4F4)),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.auto_awesome, color: isDark ? Colors.white : Colors.black87, size: 40),
                    const SizedBox(height: 10),
                    Text(
                      _t(context, 'title'),
                      style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            ListTile(
              leading: Image.network(
                'https://cdn-icons-png.flaticon.com/512/3503/3503786.png',
                width: 24,
                height: 24,
                color: isDark ? Colors.white : Colors.black87,
              ),
              title: Text(_t(context, 'history'), style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const HistoryScreen()));
              },
            ),
            ListTile(
              leading: Image.network(
                'https://cdn-icons-png.flaticon.com/512/786/786284.png',
                width: 24,
                height: 24,
                color: isDark ? Colors.white : Colors.black87,
              ),
              title: Text(_t(context, 'theme'), style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
              onTap: () {
                ChatApp.of(context).toggleTheme();
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Image.network(
                'https://cdn-icons-png.flaticon.com/512/3269/3269817.png',
                width: 24,
                height: 24,
                color: isDark ? Colors.white : Colors.black87,
              ),
              title: Text(_t(context, 'language') + " (${ChatApp.of(context).language})", style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
              onTap: () => _showLanguageSelector(context),
            ),
            ListTile(
              leading: Image.network(
                'https://cdn-icons-png.flaticon.com/512/1/1176.png',
                width: 24,
                height: 24,
                color: isDark ? Colors.white : Colors.black87,
              ),
              title: Text(_t(context, 'about'), style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
              onTap: () => _showAboutDialog(context),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Row(
                children: [
                  Builder(
                    builder: (context) => IconButton(
                      icon: Icon(Icons.menu_rounded, color: isDark ? Colors.white : Colors.black87),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _t(context, 'title'),
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: isDark ? Colors.white : Colors.black87,
                          letterSpacing: -0.5,
                        ),
                      ),
                      Text(
                        _t(context, 'subtitle'),
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark ? Colors.grey[500] : Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.82,
                  ),
                  itemCount: Persona.allPersonas.length,
                  itemBuilder: (context, index) {
                    final persona = Persona.allPersonas[index];
                    return PersonaCard(
                      persona: persona,
                      language: currentLang,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatScreen(
                              persona: persona,
                              language: currentLang,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PersonaCard extends StatelessWidget {
  final Persona persona;
  final String language;
  final VoidCallback onTap;

  const PersonaCard({
    Key? key,
    required this.persona,
    required this.language,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.black.withOpacity(0.8),
        border: Border.all(
          color: persona.color.withOpacity(0.4),
          width: 2,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: onTap,
          child: Stack(
            children: [
              if (persona.imageUrl != null)
                Positioned.fill(
                  child: Opacity(
                    opacity: 0.6,
                    child: Image.network(
                      persona.imageUrl!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.8),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: persona.color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(persona.icon, size: 22, color: persona.color),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      persona.getName(language),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      persona.getDescription(language),
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.white.withOpacity(0.7),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
