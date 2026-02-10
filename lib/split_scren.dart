import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Stack(
        children: [
          // Ornamen pojok kiri atas
          Positioned(
            top: 0,
            left: 0,
            child: CustomPaint(
              size: const Size(200, 200),
              painter: TopLeftOrnamentPainter(),
            ),
          ),
          
          // Ornamen pojok kanan bawah
          Positioned(
            bottom: 0,
            right: 0,
            child: CustomPaint(
              size: const Size(280, 280),
              painter: BottomRightOrnamentPainter(),
            ),
          ),
          
          // Logo dan text di tengah
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo dengan shadow
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Background putih
                      Container(
                        width: 90,
                        height: 90,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                      // Border hitam
                      Container(
                        width: 75,
                        height: 75,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF2C2C2C),
                            width: 3.5,
                          ),
                        ),
                      ),
                      // Lingkaran orange
                      Container(
                        width: 65,
                        height: 65,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFFFA726),
                        ),
                      ),
                      // Icon cloche
                      CustomPaint(
                        size: const Size(45, 45),
                        painter: ClochePainter(),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Text dengan font Lobster
                const Text(
                  'Jelajah kuliner',
                  style: TextStyle(
                    fontFamily: 'Lobster',
                    fontSize: 36,
                    color: Color(0xFF2C2C2C),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Ornamen kiri atas (putih)
class TopLeftOrnamentPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    const int rays = 25;
    const double sweepAngle = 90;
    
    for (int i = 0; i < rays; i++) {
      final angle1 = (i * sweepAngle / rays) * (math.pi / 180);
      final angle2 = ((i + 1) * sweepAngle / rays) * (math.pi / 180);
      
      paint.color = Colors.white.withOpacity(0.5);
      
      final path = Path();
      path.moveTo(0, 0);
      
      final x1 = size.width * math.cos(angle1);
      final y1 = size.height * math.sin(angle1);
      path.lineTo(x1, y1);
      
      final x2 = size.width * math.cos(angle2);
      final y2 = size.height * math.sin(angle2);
      path.lineTo(x2, y2);
      
      path.close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Ornamen kanan bawah (orange gradient)
class BottomRightOrnamentPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    const int rays = 35;
    const double sweepAngle = 90;
    final center = Offset(size.width, size.height);
    
    for (int i = 0; i < rays; i++) {
      final t = i / rays;
      final angle1 = (180 + i * sweepAngle / rays) * (math.pi / 180);
      final angle2 = (180 + (i + 1) * sweepAngle / rays) * (math.pi / 180);
      
      // Gradient dari orange tua ke orange muda
      paint.color = Color.lerp(
        const Color(0xFFFF6B35),
        const Color(0xFFFFD4A3),
        t,
      )!;
      
      final path = Path();
      path.moveTo(center.dx, center.dy);
      
      final radius = size.width;
      final x1 = center.dx + radius * math.cos(angle1);
      final y1 = center.dy + radius * math.sin(angle1);
      path.lineTo(x1, y1);
      
      final x2 = center.dx + radius * math.cos(angle2);
      final y2 = center.dy + radius * math.sin(angle2);
      path.lineTo(x2, y2);
      
      path.close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Icon Cloche (tutup saji)
class ClochePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2C2C2C)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    
    final center = Offset(size.width / 2, size.height / 2);
    
    // Dome (kubah)
    final domePath = Path();
    final domeRect = Rect.fromCenter(
      center: Offset(center.dx, center.dy + 3),
      width: size.width * 0.7,
      height: size.height * 0.5,
    );
    domePath.addArc(domeRect, math.pi, math.pi);
    canvas.drawPath(domePath, paint);
    
    // Handle/Knob atas
    paint.style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(center.dx, center.dy - 8),
      3.5,
      paint,
    );
    
    // Base plate
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;
    canvas.drawLine(
      Offset(size.width * 0.15, size.height * 0.75),
      Offset(size.width * 0.85, size.height * 0.75),
      paint,
    );
    
    // Steam lines (garis uap)
    paint.strokeWidth = 2;
    
    // Steam 1
    final steam1 = Path();
    steam1.moveTo(center.dx + 8, center.dy - 5);
    steam1.quadraticBezierTo(
      center.dx + 10,
      center.dy - 12,
      center.dx + 8,
      center.dy - 18,
    );
    canvas.drawPath(steam1, paint);
    
    // Steam 2
    final steam2 = Path();
    steam2.moveTo(center.dx + 14, center.dy - 3);
    steam2.quadraticBezierTo(
      center.dx + 16,
      center.dy - 10,
      center.dx + 14,
      center.dy - 16,
    );
    canvas.drawPath(steam2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}