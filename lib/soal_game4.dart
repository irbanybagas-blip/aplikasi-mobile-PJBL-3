// ============================================================================
// SOAL_GAME4.DART - Level 4
// ============================================================================

import 'package:flutter/material.dart';
import 'end_game.dart';

class SoalGame4 extends StatefulWidget {
  const SoalGame4({super.key});

  @override
  State<SoalGame4> createState() => _SoalGame4State();
}

class QuizQuestion {
  final String question;
  final String imageUrl;
  final List<String> options;
  final String correctAnswer;

  QuizQuestion({
    required this.question,
    required this.imageUrl,
    required this.options,
    required this.correctAnswer,
  });
}

class _SoalGame4State extends State<SoalGame4> {
  final List<QuizQuestion> quizData = [
    QuizQuestion(
      question:
          "Makanan khas Surabaya ini berupa lontong yang dipotong-potong dan dicampur dengan lentho (perkedel kacang tolo), tahu goreng, tauge, dan disiram kuah petis yang gurih. Apa nama makanan ini?",
      imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400&q=80",
      options: ["Lontong balap", "Lontong sayur", "Kupat tahu"],
      correctAnswer: "Lontong balap",
    ),
    QuizQuestion(
      question:
          "Jajanan khas Jawa ini terbuat dari tepung beras yang dibentuk bulat kecil berwarna hijau, diisi gula merah, dan ditaburi parutan kelapa. Saat dimakan, gula merah cair keluar dari dalamnya. Apa namanya?",
      imageUrl: "https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400&q=80",
      options: ["Klepon", "Onde-onde", "Cenil"],
      correctAnswer: "Klepon",
    ),
    QuizQuestion(
      question:
          "Makanan tradisional Jawa Tengah ini berupa nasi yang dimasak dengan santan, daun salam, dan serai. Warnanya putih pucat dan aromanya harum. Biasanya disajikan dengan ayam atau ikan. Apa nama makanan ini?",
      imageUrl: "https://images.unsplash.com/photo-1612874687551-cce44db3f9f5?w=400&q=80",
      options: ["Nasi gurih", "Nasi kuning", "Nasi liwet"],
      correctAnswer: "Nasi gurih",
    ),
    QuizQuestion(
      question:
          "Kue tradisional Jawa ini berbentuk bulat dengan warna cokelat kehitaman. Terbuat dari tepung ketan, gula merah, dan kelapa parut. Rasanya manis legit dan teksturnya padat kenyal. Apa namanya?",
      imageUrl: "https://images.unsplash.com/photo-1587314168485-3236d6710814?w=400&q=80",
      options: ["Kue lapis", "Wajik", "Jenang"],
      correctAnswer: "Wajik",
    ),
    QuizQuestion(
      question:
          "Makanan khas Yogyakarta ini berupa ayam kampung utuh yang dibakar dengan bumbu rempah dan santan hingga meresap. Kulitnya crispy dan dagingnya empuk. Biasanya dimakan dengan nasi dan sambal. Apa namanya?",
      imageUrl: "https://images.unsplash.com/photo-1598866594230-a7c12756260f?w=400&q=80",
      options: ["Ayam goreng", "Ayam bakar", "Ayam panggang"],
      correctAnswer: "Ayam bakar",
    ),
  ];

  int currentQuestion = 0;
  String? selectedAnswer;
  int score = 0;
  int answered = 0;
  bool isAnswered = false;
  bool showResult = false;

  void selectOption(String answer) {
    if (!isAnswered) {
      setState(() {
        selectedAnswer = answer;
      });
    }
  }

  void checkAnswer() {
    if (selectedAnswer == null || isAnswered) return;

    final isCorrect = selectedAnswer == quizData[currentQuestion].correctAnswer;

    setState(() {
      isAnswered = true;
      showResult = true;
      answered++;
      if (isCorrect) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (isAnswered) {
      if (currentQuestion < quizData.length - 1) {
        setState(() {
          currentQuestion++;
          selectedAnswer = null;
          isAnswered = false;
          showResult = false;
        });
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => EndGamePage(
              score: score,
              totalQuestions: quizData.length,
            ),
          ),
        );
      }
    } else {
      checkAnswer();
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = quizData[currentQuestion];
    final isCorrect = selectedAnswer == question.correctAnswer;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF4a2c5e), Color(0xFF6b4984)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 15),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Level 4',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Skor: $score / $answered',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Text(
                    question.question,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 18),

                  Container(
                    width: double.infinity,
                    height: 185,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        question.imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            color: Colors.grey[800],
                            child: Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                value: loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[800],
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.image_outlined, size: 50, color: Colors.white54),
                                SizedBox(height: 10),
                                Text(
                                  'Gambar tidak dapat dimuat',
                                  style: TextStyle(color: Colors.white54, fontSize: 12),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  if (showResult)
                    TweenAnimationBuilder(
                      tween: Tween<double>(begin: 0, end: 1),
                      duration: const Duration(milliseconds: 500),
                      builder: (context, double value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, -10 * (1 - value)),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              margin: const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: isCorrect
                                    ? Colors.green.withOpacity(0.3)
                                    : Colors.red.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: isCorrect
                                      ? Colors.green
                                      : Colors.red,
                                  width: 2,
                                ),
                              ),
                              child: Text(
                                isCorrect
                                    ? '🎉 Jawaban Benar!'
                                    : '❌ Jawaban Salah!\nYang benar: ${question.correctAnswer}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                  ...question.options.map((option) {
                    final isSelected = selectedAnswer == option;
                    final isCorrectOption = option == question.correctAnswer;
                    final showCorrect = isAnswered && isCorrectOption;
                    final showWrong = isAnswered && isSelected && !isCorrectOption;

                    return GestureDetector(
                      onTap: () => selectOption(option),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                        decoration: BoxDecoration(
                          color: showCorrect
                              ? Colors.green.withOpacity(0.4)
                              : showWrong
                                  ? Colors.red.withOpacity(0.4)
                                  : isSelected
                                      ? const Color(0xFF9333ea).withOpacity(0.4)
                                      : const Color(0xFF3d2352),
                          border: Border.all(
                            color: showCorrect
                                ? Colors.green.withOpacity(0.8)
                                : showWrong
                                    ? Colors.red.withOpacity(0.8)
                                    : isSelected
                                        ? const Color(0xFF9333ea).withOpacity(0.8)
                                        : Colors.white.withOpacity(0.15),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                option,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.white.withOpacity(0.4),
                                  width: 2,
                                ),
                                color: isSelected ? Colors.white : Colors.transparent,
                              ),
                              child: isSelected
                                  ? Center(
                                      child: Container(
                                        width: 12,
                                        height: 12,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Color(0xFF6b4984),
                                        ),
                                      ),
                                    )
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                  const SizedBox(height: 18),

                  Container(
                    width: double.infinity,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: selectedAnswer != null
                          ? const LinearGradient(
                              colors: [Color(0xFFa855f7), Color(0xFF9333ea)],
                            )
                          : null,
                      color: selectedAnswer == null
                          ? const Color(0xFFa855f7).withOpacity(0.5)
                          : null,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: selectedAnswer != null ? nextQuestion : null,
                        borderRadius: BorderRadius.circular(15),
                        child: Center(
                          child: Text(
                            isAnswered
                                ? (currentQuestion < quizData.length - 1
                                    ? 'Lanjut ke soal berikutnya'
                                    : 'Selesai')
                                : 'Klik untuk jawab',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Soal ${currentQuestion + 1} dari ${quizData.length}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}