import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final int result; // yes/no positive count
  final Map<String, dynamic>? numericAnswers; // stores numeric answers

  const ResultScreen({
    super.key,
    required this.result,
    this.numericAnswers,
  });

  // 🧠 Emotion Analysis Logic
  String _generateFeedback() {
    String feedback = "";

    if (result >= 7) {
      feedback = "You seem emotionally strong and positive! 🌟";
    } else if (result >= 4) {
      feedback =
      "You are fairly balanced, but there’s room to improve in certain areas. 💪";
    } else {
      feedback =
      "You might be going through a tough time emotionally. Take care and focus on self-care. 💙";
    }

    // Additional numeric feedback
    if (numericAnswers != null && numericAnswers!.isNotEmpty) {
      double avg = numericAnswers!.values
          .map((v) => v is int ? v : int.tryParse(v.toString()) ?? 0)
          .fold(0, (a, b) => a + b) /
          numericAnswers!.length;

      if (avg < 4) {
        feedback +=
        "\n\n⚠️ Your average numeric ratings indicate low mood or stress — focus on rest, relaxation, and mindfulness.";
      } else if (avg > 7) {
        feedback +=
        "\n\n💚 Your numeric ratings show high positivity and stability — great job maintaining a healthy balance!";
      } else {
        feedback +=
        "\n\n🟡 You are moderately balanced — keep nurturing healthy habits and emotional awareness.";
      }
    }

    return feedback;
  }

  @override
  Widget build(BuildContext context) {
    final feedback = _generateFeedback();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E1F4B), Color(0xFF2B5876)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                const Text(
                  "Your Emotion Report",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 20),

                // 🟢 Main Emotion Icon
                CircleAvatar(
                  radius: 55,
                  backgroundColor: Colors.white.withOpacity(0.15),
                  child: Icon(
                    result >= 7
                        ? Icons.sentiment_very_satisfied
                        : result >= 3
                        ? Icons.sentiment_neutral_rounded
                        : Icons.sentiment_very_dissatisfied,
                    size: 70,
                    color: Colors.tealAccent,
                  ),
                ),

                const SizedBox(height: 30),

                // 🧠 Feedback Message
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      feedback,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 📊 Numeric Summary Section
                if (numericAnswers != null && numericAnswers!.isNotEmpty)
                  Expanded(
                    flex: 2,
                    child: Container(
                      margin: const EdgeInsets.only(top: 20),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: ListView(
                        children: numericAnswers!.entries.map((entry) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    entry.key,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Text(
                                  entry.value.toString(),
                                  style: const TextStyle(
                                    color: Colors.tealAccent,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                const SizedBox(height: 20),

                // 🔁 Restart Button
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
                  },
                  icon: const Icon(Icons.replay, color: Colors.white),
                  label: const Text(
                    "Restart Test",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.tealAccent.shade700,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    shadowColor: Colors.tealAccent.withOpacity(0.3),
                    elevation: 8,
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  'Powered by Intus AI',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontStyle: FontStyle.italic,
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
