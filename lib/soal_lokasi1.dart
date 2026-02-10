// ============================================================================
// SOAL_LOKASI1.DART - Level 1 (Asal Makanan Jawa)
// ============================================================================

import 'package:flutter/material.dart';
import 'soal_lokasi2.dart';

class SoalLokasi1 extends StatefulWidget {
  final int previousScore;

  const SoalLokasi1({super.key, this.previousScore = 0});

  @override
  State<SoalLokasi1> createState() => _SoalLokasi1State();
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

class _SoalLokasi1State extends State<SoalLokasi1> {
  final quizData = QuizQuestion(
    question: "Gudeg adalah makanan khas yang terbuat dari nangka muda dimasak dengan santan dan bumbu rempah-rempah hingga berwarna cokelat kemerahan. Makanan ini biasanya disajikan dengan nasi, ayam, telur, krecek, dan sambal goreng krecek. Hidangan manis dan gurih ini berasal dari kota mana?",
    imageUrl: "aset/gudeg.jpeg",
    options: ["Yogyakarta", "Semarang", "Surabaya"],
    correctAnswer: "Yogyakarta",
  );

  String? selectedAnswer;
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

    setState(() {
      isAnswered = true;
      showResult = true;
    });
  }

  void nextLevel() {
    if (isAnswered) {
      final isCorrect = selectedAnswer == quizData.correctAnswer;
      final newScore = widget.previousScore + (isCorrect ? 1 : 0);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => SoalLokasi2(previousScore: newScore),
        ),
      );
    } else {
      checkAnswer();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCorrect = selectedAnswer == quizData.correctAnswer;

    return Scaffold(
      backgroundColor: const Color(0xFFFF6F00),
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
                        /// LEVEL & SCORE
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.arrow_back, color: Colors.white),
                              onPressed: () => Navigator.pop(context),
                            ),
                            Text(
                              'Level 1/5 | Skor: ${widget.previousScore}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        /// QUESTION
                        Text(
                          quizData.question,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 20),

                        /// IMAGE
                        Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              quizData.imageUrl,
                              width: constraints.maxWidth - 60,
                              height: (constraints.maxWidth - 60) * 0.65,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: constraints.maxWidth - 60,
                                  height: (constraints.maxWidth - 60) * 0.65,
                                  color: Colors.white24,
                                  child: const Icon(
                                    Icons.restaurant,
                                    color: Colors.white54,
                                    size: 50,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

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
                                          : '❌ Jawaban Salah!\nYang benar: ${quizData.correctAnswer}',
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
                        ...List.generate(quizData.options.length, (index) {
                          final option = quizData.options[index];
                          final isSelected = selectedAnswer == option;
                          final isCorrectOption = option == quizData.correctAnswer;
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
                                              ? const Color(0xFFE65100)
                                              : const Color(0xFFFF8A65).withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: showCorrect
                                        ? Colors.green
                                        : showWrong
                                            ? Colors.red
                                            : isSelected
                                                ? Colors.white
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
                                              color: Color(0xFFFF6F00),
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

                        /// BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: selectedAnswer != null ? nextLevel : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              disabledBackgroundColor: Colors.white.withOpacity(0.4),
                              foregroundColor: const Color(0xFFFF6F00),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              isAnswered ? 'Lanjut ke Level 2' : 'Klik untuk jawab',
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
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
          },
        ),
      ),
    );
  }
}