// ============================================================================
// SOAL_GAME1.DART - Level 1
// ============================================================================

import 'package:flutter/material.dart';
import 'end_game.dart';

class SoalGame1 extends StatefulWidget {
  const SoalGame1({super.key});

  @override
  State<SoalGame1> createState() => _SoalGame1State();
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

class _SoalGame1State extends State<SoalGame1> {
  final List<QuizQuestion> quizData = [
    QuizQuestion(
      question:
          "Makanan khas Yogyakarta dan Solo ini terbuat dari nangka muda yang dimasak dengan santan dan bumbu rempah hingga warnanya cokelat. Teksturnya empuk dan rasanya gurih manis. Sering disajikan dengan nasi hangat. Apa nama makanan ini?",
      imageUrl: "aset/gudeg.jpeg",
      options: ["Gudeg", "Tongseng", "Rawon"],
      correctAnswer: "Gudeg",
    ),
    QuizQuestion(
      question:
          "Sup khas Jawa Timur ini memiliki kuah berwarna hitam pekat karena menggunakan kluwak sebagai bumbunya. Biasanya berisi daging sapi dan dilengkapi dengan tauge, telur asin, dan sambal. Apa namanya?",
      imageUrl: "aset/rawon.jpeg",
      options: ["Rawon", "Soto", "Tengkleng"],
      correctAnswer: "Rawon",
    ),
    QuizQuestion(
      question:
          "Makanan tradisional Jawa Tengah ini terbuat dari daging kambing atau sapi yang dimasak dengan bumbu kecap manis, kol, dan tomat. Rasanya manis gurih dan biasanya dimakan dengan nasi atau lontong. Apa nama makanan ini?",
      imageUrl: "aset/tongseng.jpg",
      options: ["Tongseng", "Sate", "Tengkleng"],
      correctAnswer: "Tongseng",
    ),
    QuizQuestion(
      question:
          "Jajanan pasar khas Jawa ini berbentuk seperti lontong kecil yang dibungkus daun pisang. Terbuat dari ketan yang diberi isian unti kelapa dan ditaburi gula merah. Teksturnya kenyal dan manis. Apa namanya?",
      imageUrl: "aset/lupis.jpg",
      options: ["Lupis", "Lemper", "Ongol-ongol"],
      correctAnswer: "Lupis",
    ),
    QuizQuestion(
      question:
          "Makanan khas Solo ini berupa nasi yang dibungkus daun pisang berbentuk segitiga atau kerucut. Biasanya berisi nasi putih dengan lauk seperti ayam, telur, sambal goreng kentang, dan sambal krecek. Apa nama makanan ini?",
      imageUrl: "aset/nasi_liwet.jpg",
      options: ["Nasi liwet", "Nasi kuning", "Nasi uduk"],
      correctAnswer: "Nasi liwet",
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
        // LANGSUNG PINDAH PAGE KE END_GAME (TANPA DIALOG!)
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
      backgroundColor: const Color(0xFF4A148C),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// SCORE
                        Text(
                          'Skor: $score / $answered',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 16),

                        /// QUESTION
                        Text(
                          question.question,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 16),

                        /// IMAGE
                        Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              question.imageUrl,
                              width: constraints.maxWidth - 60,
                              height: (constraints.maxWidth - 60) * 0.65,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: constraints.maxWidth - 60,
                                  height: (constraints.maxWidth - 60) * 0.65,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[800],
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(
                                    Icons.image,
                                    color: Colors.white54,
                                    size: 50,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// RESULT MESSAGE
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
                                        color: isCorrect ? Colors.green : Colors.red,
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

                        /// ANSWERS
                        ...List.generate(question.options.length, (index) {
                          final option = question.options[index];
                          final isSelected = selectedAnswer == option;
                          final isCorrectOption = option == question.correctAnswer;
                          final showCorrect = isAnswered && isCorrectOption;
                          final showWrong = isAnswered && isSelected && !isCorrectOption;

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: GestureDetector(
                              onTap: () => selectOption(option),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 13,
                                ),
                                decoration: BoxDecoration(
                                  color: showCorrect
                                      ? Colors.green.withOpacity(0.4)
                                      : showWrong
                                          ? Colors.red.withOpacity(0.4)
                                          : isSelected
                                              ? const Color(0xFF6A1B9A)
                                              : const Color(0xFF5E35B1).withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: showCorrect
                                        ? Colors.green
                                        : showWrong
                                            ? Colors.red
                                            : isSelected
                                                ? const Color(0xFF9C27B0)
                                                : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        option,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 200),
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.white.withOpacity(0.3),
                                      ),
                                      child: isSelected
                                          ? const Icon(
                                              Icons.check,
                                              color: Color(0xFF6A1B9A),
                                              size: 16,
                                            )
                                          : null,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),

                        const Spacer(),

                        /// SUBMIT BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: selectedAnswer != null ? nextQuestion : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFAB47BC),
                              disabledBackgroundColor:
                                  const Color(0xFF5E35B1).withOpacity(0.5),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              isAnswered
                                  ? (currentQuestion < quizData.length - 1
                                      ? 'Lanjut ke soal berikutnya'
                                      : 'Selesai')
                                  : 'Klik untuk jawab',
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        /// NEXT LEVEL
                        Center(
                          child: Text(
                            'Soal ${currentQuestion + 1} dari ${quizData.length}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}