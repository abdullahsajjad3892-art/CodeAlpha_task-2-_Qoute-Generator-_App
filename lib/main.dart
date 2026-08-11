import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const RandomQuoteApp());
}

class RandomQuoteApp extends StatelessWidget {
  const RandomQuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Random Quote Generator',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const QuoteHomeScreen(),
    );
  }
}

class QuoteHomeScreen extends StatefulWidget {
  const QuoteHomeScreen({super.key});

  @override
  State<QuoteHomeScreen> createState() => _QuoteHomeScreenState();
}

class _QuoteHomeScreenState extends State<QuoteHomeScreen> {
  final List<Map<String, String>> _quotes = const [
    {
      "text": "The only way to do great work is to love what you do.",
      "author": "Steve Jobs"
    },
    {
      "text": "Innovation distinguishes between a leader and a follower.",
      "author": "Steve Jobs"
    },
    {
      "text": "Your time is limited, so don't waste it living someone else's life.",
      "author": "Steve Jobs"
    },
    {
      "text": "The future belongs to those who believe in the beauty of their dreams.",
      "author": "Eleanor Roosevelt"
    },
    {
      "text": "It always seems impossible until it's done.",
      "author": "Nelson Mandela"
    },
    {
      "text": "Success is not final, failure is not fatal: it is the courage to continue that counts.",
      "author": "Winston Churchill"
    },
    {
      "text": "Believe you can and you're halfway there.",
      "author": "Theodore Roosevelt"
    },
    {
      "text": "The mind is everything. What you think you become.",
      "author": "Buddha"
    },
    {
      "text": "An unexamined life is not worth living.",
      "author": "Socrates"
    },
    {
      "text": "Happiness depends upon ourselves.",
      "author": "Aristotle"
    },
    {
      "text": "Turn your wounds into wisdom.",
      "author": "Oprah Winfrey"
    },
    {
      "text": "Change the world by being yourself.",
      "author": "Amy Poehler"
    },
    {
      "text": "Every moment is a fresh beginning.",
      "author": "T.S. Eliot"
    },
    {
      "text": "Never regret anything that made you smile.",
      "author": "Mark Twain"
    },
    {
      "text": "Die with memories, not dreams.",
      "author": "Unknown"
    },
    {
      "text": "Aspire to inspire before we expire.",
      "author": "Unknown"
    },
    {
      "text": "Everything you can imagine is real.",
      "author": "Pablo Picasso"
    },
    {
      "text": "Simplicity is the ultimate sophistication.",
      "author": "Leonardo da Vinci"
    },
    {
      "text": "Whatever you are, be a good one.",
      "author": "Abraham Lincoln"
    },
    {
      "text": "Be so good they can't ignore you.",
      "author": "Steve Martin"
    },
    {
      "text": "Dream big and dare to fail.",
      "author": "Norman Vaughan"
    },
    {
      "text": "Action is the foundational key to all success.",
      "author": "Pablo Picasso"
    },
    {
      "text": "Do one thing every day that scares you.",
      "author": "Eleanor Roosevelt"
    },
    {
      "text": "Smart people learn from everything, average from experience, stupid from answers.",
      "author": "Socrates"
    },
    {
      "text": "You must be the change you wish to see in the world.",
      "author": "Mahatma Gandhi"
    },
  ];

  late Map<String, String> _currentQuote;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _getRandomQuote();
  }

  void _getRandomQuote() {
    setState(() {
      int index = _random.nextInt(_quotes.length);
      _currentQuote = _quotes[index];
    });
  }

  void _copyToClipboard() {
    final textToCopy = '"${_currentQuote['text']}"\n- ${_currentQuote['author']}';
    Clipboard.setData(ClipboardData(text: textToCopy));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white, size: 20),
            SizedBox(width: 10),
            Text('Quote copied to clipboard!'),
          ],
        ),
        backgroundColor: const Color(0xFF4A00E0),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              children: [
                // Header Title
                const Padding(
                  padding: EdgeInsets.only(top: 12.0, bottom: 24.0),
                  child: Text(
                    'Daily Motivation',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
                
                const Spacer(),

                // Animated Quote Card
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(scale: animation, child: child),
                    );
                  },
                  child: Container(
                    key: ValueKey<String>(_currentQuote["text"]!),
                    width: double.infinity,
                    padding: const EdgeInsets.all(28.0),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(28.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 25,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4A00E0).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.format_quote_rounded,
                            size: 36,
                            color: Color(0xFF4A00E0),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          _currentQuote["text"]!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E1B4B),
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "― ${_currentQuote["author"]!}",
                            style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.w600,
                              fontStyle: FontStyle.italic,
                              color: Colors.purple.shade900.withOpacity(0.7),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Divider(height: 1, color: Color(0xFFE2E8F0)),
                        const SizedBox(height: 12),
                        
                        // Action Bar (Copy Button)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              onPressed: _copyToClipboard,
                              icon: const Icon(Icons.copy_rounded),
                              color: const Color(0xFF4A00E0),
                              tooltip: 'Copy Quote',
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),

                const Spacer(),

                // Primary Button
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton.icon(
                    onPressed: _getRandomQuote,
                    icon: const Icon(Icons.autorenew_rounded, size: 24),
                    label: const Text(
                      'New Quote',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF4A00E0),
                      elevation: 8,
                      shadowColor: Colors.black.withOpacity(0.3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}