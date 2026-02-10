// ============================================================================
// SOAL_GAME2.DART - Level 2
// ============================================================================

import 'package:flutter/material.dart';
import 'end_game.dart';

class SoalGame2 extends StatefulWidget {
  const SoalGame2({super.key});

  @override
  State<SoalGame2> createState() => _SoalGame2State();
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

class _SoalGame2State extends State<SoalGame2> {
  final List<QuizQuestion> quizData = [
    QuizQuestion(
      question:
          "Makanan khas Semarang ini terbuat dari tahu yang digoreng lalu diisi dengan campuran tauge, mie, dan daging cincang. Disajikan dengan kuah kental berwarna cokelat dan kecap manis. Apa nama makanan ini?",
      imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400&q=80",
      options: ["Tahu gimbal", "Tahu petis", "Tahu isi"],
      correctAnswer: "Tahu gimbal",
    ),
    QuizQuestion(
      question:
          "Jajanan khas Surabaya ini berbentuk bulat gepeng dan terbuat dari singkong yang difermentasi kemudian digoreng. Teksturnya renyah di luar dan lembut di dalam. Biasanya disajikan dengan cabai rawit. Apa namanya?",
      imageUrl: "https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400&q=80",
      options: ["Tahu tek", "Tape goreng", "Lontong balap"],
      correctAnswer: "Tape goreng",
    ),
    QuizQuestion(
      question:
          "Makanan tradisional Jawa Tengah ini terbuat dari daging ayam yang dimasak dengan bumbu opor bersantan. Kuahnya berwarna putih kekuningan dan rasanya gurih. Biasanya disajikan saat lebaran. Apa nama makanan ini?",
      imageUrl: "https://images.unsplash.com/photo-1598866594230-a7c12756260f?w=400&q=80",
      options: ["Opor ayam", "Soto ayam", "Ayam goreng"],
      correctAnswer: "Opor ayam",
    ),
    QuizQuestion(
      question:
          "Sup khas Jawa Tengah dan Yogyakarta ini berisi potongan daging ayam dengan kuah bening berwarna kuning. Dilengkapi dengan mie, tauge, kubis, dan kerupuk. Biasanya diberi perasan jeruk nipis. Apa namanya?",
      imageUrl: "https://images.unsplash.com/photo-1604908550566-8a3rd991f7f8?w=400&q=80",
      options: ["Soto ayam", "Sop ayam", "Bakso"],
      correctAnswer: "Soto ayam",
    ),
    QuizQuestion(
      question:
          "Makanan khas Solo ini berupa sup dengan isian jeroan sapi seperti usus, babat, dan hati. Kuahnya bening dengan bumbu rempah yang kuat. Biasanya dimakan dengan nasi putih hangat. Apa nama makanan ini?",
      imageUrl: "https://images.unsplash.com/photo-1547928576-ec2c6b0e1e0b?w=400&q=80",
      options: ["Tengkleng", "Soto", "Tongseng"],
      correctAnswer: "Tengkleng",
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
                        'Level 2',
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