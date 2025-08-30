// main.dart
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const TranslationApp());
}

class TranslationApp extends StatelessWidget {
  const TranslationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alpha Translation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.cyan,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => SplashScreen(),
        '/home': (context) => const TranslatePage(),
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller)
      ..addListener(() {
        setState(() {});
      });
    _controller.forward();

    // Navigate to TranslatePage after 3 seconds
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Opacity(
          opacity: _animation.value,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/Translation_logo.jpg',
                width: 200,
                height: 200,
              ),
              SizedBox(height: 20),
              Text(
                'Welcome',
                style: TextStyle(
                  fontSize: 32,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TranslatePage extends StatefulWidget {
  const TranslatePage({super.key});

  @override
  State<TranslatePage> createState() => _TranslatePageState();
}

class _TranslatePageState extends State<TranslatePage> {
  String fromLanguage = "";
  String toLanguage = "";
  String inputText = "";
  String translatedText = "";
  bool isTranslating = false;
  String? error;
  bool showLanguageSelector = false;

  final List<String> languages = [
    'English', 'Spanish', 'French', 'German', 
    'Italian', 'Chinese', 'Japanese', 'Korean', 'Russian'
  ];

  Future<void> handleTranslate() async {
    if (inputText.isEmpty || fromLanguage.isEmpty || toLanguage.isEmpty) {
      setState(() {
        error = "Please select languages and enter text";
      });
      return;
    }

    setState(() {
      isTranslating = true;
      error = null;
    });

    try {
      final translation = await TranslationService.translate(
        inputText, 
        fromLanguage, 
        toLanguage
      );
      
      setState(() {
        translatedText = translation;
      });
    } catch (err) {
      setState(() {
        error = "Translation failed: $err";
      });
    } finally {
      setState(() {
        isTranslating = false;
      });
    }
  }

  void swapLanguages() {
    setState(() {
      final temp = fromLanguage;
      fromLanguage = toLanguage;
      toLanguage = temp;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 700;
    
    return Scaffold(
      appBar: isDesktop ? null : AppBar(
        title: const Text('Alpha Translation'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.cyan,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Colors.black,
          border: Border.all(color: Colors.cyan, width: isDesktop ? 1 : 0),
        ),
        padding: EdgeInsets.all(isDesktop ? 20 : 16),
        child: Column(
          children: [
            if (isDesktop) const DesktopNavbar(),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Input Text Field
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A1A),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.cyan),
                          ),
                          child: TextField(
                            maxLines: null,
                            expands: true,
                            decoration: const InputDecoration(
                              hintText: "Enter text to translate",
                              border: InputBorder.none,
                              hintStyle: TextStyle(color: Colors.cyan),
                            ),
                            style: const TextStyle(color: Colors.cyan),
                            onChanged: (value) {
                              setState(() {
                                inputText = value;
                              });
                            },
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Language Selection and Translate Button Row
                      SizedBox(
                        height: 50,
                        child: Row(
                          children: [
                            // From Language
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    showLanguageSelector = true;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1A1A1A),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.cyan),
                                  ),
                                  child: Center(
                                    child: Text(
                                      fromLanguage.isEmpty ? "Select language" : fromLanguage,
                                      style: const TextStyle(color: Colors.cyan),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            
                            const SizedBox(width: 10),
                            
                            // Swap Button
                            GestureDetector(
                              onTap: swapLanguages,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1A1A1A),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.cyan),
                                ),
                                child: const Icon(
                                  Icons.compare_arrows,
                                  color: Colors.cyan,
                                  size: 24,
                                ),
                              ),
                            ),
                            
                            const SizedBox(width: 10),
                            
                            // To Language
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    showLanguageSelector = true;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1A1A1A),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.cyan),
                                  ),
                                  child: Center(
                                    child: Text(
                                      toLanguage.isEmpty ? "Select language" : toLanguage,
                                      style: const TextStyle(color: Colors.cyan),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            
                            const SizedBox(width: 10),
                            
                            // Translate Button
                            SizedBox(
                              width: 120,
                              child: ElevatedButton(
                                onPressed: isTranslating ? null : handleTranslate,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  foregroundColor: Colors.cyan,
                                  side: const BorderSide(color: Colors.cyan),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: isTranslating 
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          color: Colors.cyan,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Text("Translate"),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Output Text Field
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A1A),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.cyan),
                          ),
                          child: SingleChildScrollView(
                            child: Text(
                              translatedText,
                              style: const TextStyle(color: Colors.cyan),
                            ),
                          ),
                        ),
                      ),
                      
                      // Error Message
                      if (error != null)
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(top: 16),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF6B6B).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFFFF6B6B)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "Error: $error",
                                  style: const TextStyle(color: Color(0xFFFF6B6B)),
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    error = null;
                                  });
                                },
                                icon: const Icon(Icons.close, color: Color(0xFFFF6B6B)),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      
      // Language Selector Bottom Sheet
      bottomSheet: showLanguageSelector ? LanguageSelector(
        languages: languages,
        fromLanguage: fromLanguage,
        toLanguage: toLanguage,
        onSelectFrom: (lang) {
          setState(() {
            fromLanguage = lang;
          });
        },
        onSelectTo: (lang) {
          setState(() {
            toLanguage = lang;
          });
        },
        onClose: () {
          setState(() {
            showLanguageSelector = false;
          });
        },
      ) : null,
    );
  }
}

class LanguageSelector extends StatelessWidget {
  final List<String> languages;
  final String fromLanguage;
  final String toLanguage;
  final Function(String) onSelectFrom;
  final Function(String) onSelectTo;
  final VoidCallback onClose;
  
  const LanguageSelector({
    super.key,
    required this.languages,
    required this.fromLanguage,
    required this.toLanguage,
    required this.onSelectFrom,
    required this.onSelectTo,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 700;
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        border: Border.all(color: Colors.cyan),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Text(
                "Select Languages",
                style: TextStyle(color: Colors.cyan, fontSize: 18),
              ),
              const Spacer(),
              IconButton(
                onPressed: onClose,
                icon: const Icon(Icons.close, color: Colors.cyan),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // From Language Section
          const Text(
            "From Language:",
            style: TextStyle(color: Colors.cyan),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: languages.map((lang) {
              return FilterChip(
                label: Text(lang),
                labelStyle: TextStyle(
                  color: fromLanguage == lang ? Colors.black : Colors.cyan,
                ),
                backgroundColor: fromLanguage == lang 
                  ? Colors.cyan 
                  : const Color(0xFF2A2A2A),
                selected: fromLanguage == lang,
                onSelected: (selected) {
                  onSelectFrom(lang);
                },
              );
            }).toList(),
          ),
          
          const SizedBox(height: 16),
          
          // Swap Icon
          const Icon(Icons.compare_arrows, color: Colors.cyan),
          
          const SizedBox(height: 16),
          
          // To Language Section
          const Text(
            "To Language:",
            style: TextStyle(color: Colors.cyan),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: languages.map((lang) {
              return FilterChip(
                label: Text(lang),
                labelStyle: TextStyle(
                  color: toLanguage == lang ? Colors.black : Colors.cyan,
                ),
                backgroundColor: toLanguage == lang 
                  ? Colors.cyan 
                  : const Color(0xFF2A2A2A),
                selected: toLanguage == lang,
                onSelected: (selected) {
                  onSelectTo(lang);
                },
              );
            }).toList(),
          ),
          
          if (isDesktop) 
            TextButton(
              onPressed: onClose,
              child: const Text("Close", style: TextStyle(color: Colors.cyan)),
            ),
        ],
      ),
    );
  }
}

class DesktopNavbar extends StatelessWidget {
  const DesktopNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        border: Border.all(color: Colors.cyan),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.cyan,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.translate, color: Colors.black),
          ),
          const SizedBox(width: 16),
          const Text(
            "Alpha Translation",
            style: TextStyle(color: Colors.cyan, fontSize: 24),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

// Translation Service (API calls)
class TranslationService {
  static const String baseUrl = 'http://localhost:3000';
  
  static Future<String> translate(
    String text, 
    String sourceLang, 
    String targetLang
  ) async {
    try {
      print('Attempting to connect to: $baseUrl/api/translate');
      print('Request payload: {"text": "$text", "sourceLang": "$sourceLang", "targetLang": "$targetLang"}');
      
      final response = await http.post(
        Uri.parse('$baseUrl/api/translate'), // Added /api prefix
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'text': text,
          'sourceLang': sourceLang,
          'targetLang': targetLang,
        }),
      ).timeout(const Duration(seconds: 10));

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['translation'];
      } else {
        throw Exception('Failed to translate: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Translation error: $e');
      if (e.toString().contains('SocketException') || 
          e.toString().contains('Connection refused') ||
          e.toString().contains('Failed host lookup')) {
        throw Exception('Cannot connect to server. Please ensure your backend is running on localhost:3000');
      } else if (e.toString().contains('TimeoutException')) {
        throw Exception('Request timed out. The server might be busy or not responding.');
      }
      throw Exception('Translation error: $e');
    }
  }

  // Test connection to backend
  static Future<bool> testConnection() async {
    try {
      print('Testing connection to: $baseUrl');
      final response = await http.get(Uri.parse('$baseUrl'))
          .timeout(const Duration(seconds: 5));
      print('Connection test successful: ${response.statusCode}');
      return response.statusCode == 200;
    } catch (e) {
      print('Connection test failed: $e');
      return false;
    }
  }
}