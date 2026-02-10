import 'package:flutter/material.dart';
import 'soal_game1.dart';
import 'soal_game2.dart';
import 'soal_game3.dart';
import 'soal_game4.dart';
import 'soal_game5.dart';

// =============================================================================
// LEVEL SELECTION PURPLE PAGE
// =============================================================================
class LevelSelectionPage extends StatelessWidget {
  const LevelSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            /// APP BAR PURPLE
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF6A1B9A),
                    Color(0xFF8E24AA),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      const Text(
                        'Pilih Level',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tebak Nama Makanan',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// LEVEL GRID
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.count(
                  physics: const BouncingScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.95,
                  children: List.generate(5, (index) {
                    final level = index + 1;
                    final isUnlocked = level == 1;

                    return _PurpleLevelCard(
                      level: level,
                      isUnlocked: isUnlocked,
                      onTap: () {
                        if (isUnlocked) {
                          Widget targetPage;
                          switch (level) {
                            case 1:
                              targetPage = const SoalGame1();
                              break;
                            case 2:
                              targetPage = const SoalGame2();
                              break;
                            case 3:
                              targetPage = const SoalGame3();
                              break;
                            case 4:
                              targetPage = const SoalGame4();
                              break;
                            case 5:
                              targetPage = const SoalGame5();
                              break;
                            default:
                              targetPage = const SoalGame1();
                          }

                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => targetPage),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Level $level masih terkunci!'),
                              backgroundColor: Colors.red.shade400,
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        }
                      },
                    );
                  }),
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// PURPLE LEVEL CARD
// =============================================================================
class _PurpleLevelCard extends StatelessWidget {
  const _PurpleLevelCard({
    required this.level,
    required this.isUnlocked,
    required this.onTap,
  });

  final int level;
  final bool isUnlocked;
  final VoidCallback onTap;

  Color get _cardColor {
    if (level == 1) return const Color(0xFFAB47BC);
    if (level <= 3) return const Color(0xFF7B1FA2);
    return const Color(0xFF4A148C);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              top: -25,
              right: -25,
              child: Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: -15,
              left: -15,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isUnlocked ? Icons.lock_open : Icons.lock,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Level $level',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isUnlocked
                            ? Colors.white.withOpacity(0.25)
                            : Colors.black.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        isUnlocked ? 'Mulai' : 'Terkunci',
                        style: TextStyle(
                          color: isUnlocked ? Colors.white : Colors.white70,
                          fontSize: 12,
                          fontWeight: isUnlocked ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}