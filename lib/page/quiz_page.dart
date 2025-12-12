import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int xp = 0;
  int level = 1;
  int questionIndex = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Manakah makanan yang termasuk sumber protein?",
      "options": ["Nasi", "Ayam", "Mangga", "Wortel"],
      "answer": "Ayam",
    },
    {
      "question": "Buah yang kaya vitamin C adalah?",
      "options": ["Jeruk", "Roti", "Daging", "Kentang"],
      "answer": "Jeruk",
    }
  ];

  /// XP Needed Per Level
  int xpToNextLevel(int level) {
    return level * 100; // contoh: Level 1 = 100 XP, Level 2 = 200 XP...
  }

  void checkAnswer(String selectedAnswer) {
    String correctAnswer = questions[questionIndex]["answer"];

    if (selectedAnswer == correctAnswer) {
      setState(() {
        xp += 10;
      });

      _checkLevelUp();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Benar! +10 XP 🎉"),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Jawaban salah!"),
          backgroundColor: Colors.red,
        ),
      );
    }

    // Pindah ke soal berikutnya
    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;

      setState(() {
        if (questionIndex < questions.length - 1) {
          questionIndex++;
        } else {
          _showFinishDialog();
        }
      });
    });
  }

  void _checkLevelUp() {
    int neededXP = xpToNextLevel(level);

    if (xp >= neededXP) {
      setState(() {
        level++;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Level Up! Sekarang Level $level ⭐"),
          backgroundColor: Colors.blue,
        ),
      );
    }
  }

  void _showFinishDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Kuis Selesai!"),
        content: Text("XP Total: $xp\nLevel: $level"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                xp = 0;
                level = 1;
                questionIndex = 0;
              });
            },
            child: const Text("Main Lagi"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = questions[questionIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kuis Edukasi Gizi"),
        backgroundColor: Colors.green,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // XP & Level Display
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.star, color: Colors.orange, size: 35),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("XP: $xp",
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      Text("Level: $level",
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w500)),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),

            Text(
              data["question"],
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            ...data["options"].map<Widget>((opt) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade400,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => checkAnswer(opt),
                  child: Text(opt, style: const TextStyle(fontSize: 18)),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
