import 'package:flutter/material.dart';
import 'authentication_screen.dart';

class MoodMotivationScreen extends StatefulWidget {
  const MoodMotivationScreen({super.key});

  @override
  State<MoodMotivationScreen> createState() => _MoodMotivationScreenState();
}

class _MoodMotivationScreenState extends State<MoodMotivationScreen>
    with SingleTickerProviderStateMixin {
  String? selectedMood;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  final List<Map<String, String>> moods = [
    {'emoji': '😊', 'label': 'Happy'},
    {'emoji': '😔', 'label': 'Sad'},
    {'emoji': '😠', 'label': 'Angry'},
    {'emoji': '😰', 'label': 'Stressed'},
    {'emoji': '😌', 'label': 'Calm'},
  ];

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(_fadeController);

    // Initially no mood selected, so fade animation not run yet
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  String getMotivationalQuote() {
    switch (selectedMood) {
      case '😊':
        return "Keep shining and spreading happiness 🌟";
      case '😔':
        return "It’s okay to feel sad. This too shall pass 🌧️";
      case '😠':
        return "Take a deep breath, let go of the tension 🧘";
      case '😰':
        return "You’ve survived 100% of your hardest days 💪";
      case '😌':
        return "Hold on to this calm – it’s golden 🌿";
      default:
        return "Select a mood to get your daily boost!";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Colorful Banner Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                margin: const EdgeInsets.only(bottom: 30),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.teal.shade300, Colors.teal.shade100],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.teal.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Text(
                  'How are you feeling today?',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              // Mood Selector with Bounce Animation
              Wrap(
                spacing: 14,
                runSpacing: 14,
                alignment: WrapAlignment.center,
                children: moods.map((mood) {
                  bool isSelected = selectedMood == mood['emoji'];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedMood = mood['emoji'];
                      });
                      _fadeController.forward(
                        from: 0,
                      ); // Restart fade animation
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.teal.shade100 : Colors.white,
                        border: Border.all(
                          color:
                              isSelected ? Colors.teal : Colors.grey.shade300,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TweenAnimationBuilder<double>(
                            tween: Tween<double>(
                              begin: 1,
                              end: isSelected ? 1.3 : 1,
                            ), // Scale up if selected
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOutBack,
                            builder: (context, scale, child) {
                              return Transform.scale(
                                scale: scale,
                                child: Text(
                                  mood['emoji']!,
                                  style: const TextStyle(fontSize: 28),
                                ),
                              );
                            },
                          ),
                          const SizedBox(width: 8),
                          Text(
                            mood['label']!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? Colors.teal.shade900
                                  : Colors.grey.shade800,
                            ),
                          ),
                          if (isSelected)
                            const Padding(
                              padding: EdgeInsets.only(left: 6),
                              child: Icon(
                                Icons.check_circle,
                                size: 18,
                                color: Colors.teal,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 40),

              // Motivational Quote with Fade Animation
              FadeTransition(
                opacity: _fadeAnimation,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(20),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.teal.shade200),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.teal.shade100.withOpacity(0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Text(
                    getMotivationalQuote(),
                    style: TextStyle(
                      fontSize: 18,
                      fontStyle: FontStyle.italic,
                      color: Colors.teal.shade900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              const Spacer(),

              // Get Started Button
              AnimatedOpacity(
                opacity: selectedMood != null ? 1.0 : 0.4,
                duration: const Duration(milliseconds: 500),
                child: ElevatedButton(
                  onPressed: selectedMood == null
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AuthenticationScreen(),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade600,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 6,
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
