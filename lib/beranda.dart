import 'package:flutter/material.dart';
import 'level.dart'; // Import untuk mode purple
import 'level_lokasi.dart'; // Import untuk mode orange
import 'pringkat.dart'; // Import halaman leaderboard

// Class name diubah menjadi BerandaPage untuk konsistensi dengan login.dart
class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              /// TOP CARD - REDUCED
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFB98A),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const CircleAvatar(
                            radius: 20,
                            backgroundImage: AssetImage("aset/profil.jpg"),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          "Budiman",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: const [
                              Icon(Icons.emoji_events, size: 16, color: Colors.black87),
                              SizedBox(width: 4),
                              Text("peringkat ke 2", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.black87)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        StatWidget(title: "Total Main", value: "134"),
                        StatWidget(title: "Total Benar", value: "570"),
                        StatWidget(title: "Total Salah", value: "100"),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              /// PROGRESS CARD - REDUCED
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.black87, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("perkembangan hari ini", style: TextStyle(fontSize: 12)),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        height: 10,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(colors: [Color(0xFF4CAF50), Color(0xFFFFEB3B)]),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Text("Poin anda: 1550", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            // Navigasi ke halaman leaderboard
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LeaderboardPage(),
                              ),
                            );
                          },
                          child: Row(
                            children: const [
                              Icon(Icons.emoji_events, size: 14, color: Colors.black87),
                              SizedBox(width: 4),
                              Text("Lihat peringkat", style: TextStyle(fontSize: 12, color: Colors.black87, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              /// GAME MODE - SUPER COMPACT
              const Text('Pilih Mode Permainan', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),

              const SizedBox(height: 6),

              SizedBox(
                height: 85,
                child: Row(
                  children: [
                    // MODE PURPLE - TEBAK NAMA MAKANAN
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Navigate to Purple Level Selection (Tebak Nama Makanan)
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LevelSelectionPage(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)]),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [BoxShadow(color: Color(0xFF6A1B9A).withOpacity(0.25), blurRadius: 4, offset: const Offset(0, 2))],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.25),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.restaurant, color: Colors.white, size: 20),
                              ),
                              const SizedBox(height: 6),
                              const Text('Tebak Nama\nMakanan', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, height: 1.1)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // MODE ORANGE - TEBAK ASAL MAKANAN
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Navigate to Orange Level Selection (Tebak Asal Makanan)
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LevelSelectionOranPage(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFFFF6F00), Color(0xFFFF8F00)]),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [BoxShadow(color: Color(0xFFFF6F00).withOpacity(0.25), blurRadius: 4, offset: const Offset(0, 2))],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.25),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.map, color: Colors.white, size: 20),
                              ),
                              const SizedBox(height: 6),
                              const Text('Tebak Asal\nMakanan', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, height: 1.1)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              /// BOTTOM CARD - COMPACT
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.black87, width: 2),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Tekan salah satu untuk\nbermain dan belajar",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, height: 1.3),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 44,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFEB3B),
                            foregroundColor: Colors.black87,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Lanjutkan Game'),
                                backgroundColor: Color(0xFFFFEB3B),
                              ),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.play_arrow_rounded, size: 24),
                              SizedBox(width: 8),
                              Text("Lanjutkan game", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 44,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF9800),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Mulai Game Baru'),
                                backgroundColor: Color(0xFFFF9800),
                              ),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.add_circle_outline, size: 24),
                              SizedBox(width: 8),
                              Text("Mulai game baru", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                            ],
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

class StatWidget extends StatelessWidget {
  final String title;
  final String value;

  const StatWidget({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 11, color: Colors.black87)),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.black)),
      ],
    );
  }
}

// Untuk backward compatibility, tambahkan alias
class DashboardPage extends BerandaPage {
  const DashboardPage({super.key});
}