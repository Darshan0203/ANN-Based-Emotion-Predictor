import 'dart:math';
import 'package:flutter/material.dart';
import '../data/question_pool.dart';
import 'result_screen.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen>
    with SingleTickerProviderStateMixin {
  late List<Map<String, dynamic>> questions;
  int currentIndex = 0;
  int yesCount = 0;
  Map<String, dynamic> numericAnswers = {};
  final TextEditingController _numController = TextEditingController();

  late AnimationController _controller;
  late Animation<Color?> _color1;
  late Animation<Color?> _color2;

  @override
  void initState() {
    super.initState();
    // Initialize questions
    questions = (questionPool..shuffle(Random())).take(10).toList();

    // 🎨 Animation setup (same as HomeScreen)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    _color1 = ColorTween(
      begin: Colors.teal.shade800,
      end: Colors.indigo.shade900,
    ).animate(_controller);

    _color2 = ColorTween(
      begin: Colors.blueGrey.shade800,
      end: Colors.deepPurple.shade700,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    _numController.dispose();
    super.dispose();
  }

  void _nextQuestion([bool? isYes]) {
    if (isYes != null && isYes) yesCount++;
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        _numController.clear();
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            result: yesCount,
            numericAnswers: numericAnswers,
          ),
        ),
      );
    }
  }

  void _submitNumericAnswer() {
    if (_numController.text.isEmpty) return;
    numericAnswers[questions[currentIndex]["text"]] =
        int.tryParse(_numController.text) ?? 0;
    _nextQuestion();
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentIndex];

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [_color1.value!, _color2.value!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      currentQuestion["text"],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        height: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 30),
                    if (currentQuestion["type"] == "yesno")
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            onPressed: () => _nextQuestion(false),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent.shade200,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 25, vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(40),
                              ),
                              elevation: 6,
                            ),
                            child: const Text(
                              "No",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => _nextQuestion(true),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.greenAccent.shade700,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 25, vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(40),
                              ),
                              elevation: 6,
                            ),
                            child: const Text(
                              "Yes",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      )
                    else ...[
                      TextField(
                        controller: _numController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: "Enter a number",
                          hintStyle: TextStyle(color: Colors.white70),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _submitNumericAnswer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.tealAccent.shade700,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 6,
                        ),
                        child: const Text(
                          "Next",
                          style:
                          TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ),
                    ]
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
