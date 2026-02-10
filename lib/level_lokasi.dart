import 'package:flutter/material.dart';
import 'soal_lokasi1.dart';
import 'soal_lokasi2.dart';
import 'soal_lokasi3.dart';
import 'soal_lokasi4.dart';
import 'soal_lokasi5.dart';

// =============================================================================
// LEVEL SELECTION OREN PAGE
// =============================================================================
class LevelSelectionOranPage extends StatelessWidget {
  const LevelSelectionOranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            /// APP BAR OREN
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFE65100),
                    Color(0xFFFF8F00),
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
                  // Sub text
                  const Text(
                    'Tebak Asal Makanan',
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

                    return _OranLevelCard(
                      level: level,
                      isUnlocked: isUnlocked,
                      onTap: () {
                        if (isUnlocked) {
                          // Navigasi ke soal lokasi sesuai level
                          Widget targetPage;
                          switch (level) {
                            case 1:
                              targetPage = const SoalLokasi1();
                              break;
                            case 2:
                              targetPage = const SoalLokasi2(previousScore: 0);
                              break;
                            case 3:
                              targetPage = const SoalLokasi3(previousScore: 0);
                              break;
                            case 4:
                              targetPage = const SoalLokasi4(previousScore: 0);
                              break;
                            case 5:
                              targetPage = const SoalLokasi5(previousScore: 0);
                              break;
                            default:
                              targetPage = const SoalLokasi1();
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
// ORANGE LEVEL CARD
// =============================================================================
class _OranLevelCard extends StatelessWidget {
  const _OranLevelCard({
    super.key,
    required this.level,
    required this.isUnlocked,
    required this.onTap,
  });

  final int level;
  final bool isUnlocked;
  final VoidCallback onTap;

  Color get _cardColor {
    if (level == 1) return const Color(0xFFFFB74D); // light orange — unlocked
    if (level <= 3) return const Color(0xFFE64A19); // deep orange
    return const Color(0xFFBF360C);                 // burnt dark orange
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          height: double.infinity,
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
            clipBehavior: Clip.hardEdge,
            children: [
              // Deco circle besar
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
              // Deco circle kecil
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

              // Konten
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Icon lock
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            isUnlocked ? Icons.lock_open : Icons.lock,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Level text
                      Text(
                        'Level $level',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 6),

                      // Badge
                      if (!isUnlocked)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'Terkunci',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        )
                      else
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'Mulai',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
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
      ),
    );
  }
}