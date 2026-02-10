import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// LEADERBOARD USER MODEL
class LeaderboardUser {
  final int rank;
  final String name;
  final int score;
  final String imageUrl;
  final String trend; // 'up', 'down', 'neutral'

  LeaderboardUser({
    required this.rank,
    required this.name,
    required this.score,
    required this.imageUrl,
    required this.trend,
  });
}

class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> with SingleTickerProviderStateMixin {
  String selectedTab = 'Hari';
  late ScrollController _scrollController;

  // Data untuk setiap tab
  final Map<String, List<LeaderboardUser>> leaderboardData = {
    'Hari': [
      LeaderboardUser(rank: 1, name: 'Iman', score: 2110, imageUrl: 'https://i.pravatar.cc/150?img=1', trend: 'up'),
      LeaderboardUser(rank: 2, name: 'Budiman', score: 1954, imageUrl: 'https://i.pravatar.cc/150?img=3', trend: 'down'),
      LeaderboardUser(rank: 3, name: 'Bambang', score: 1670, imageUrl: 'https://i.pravatar.cc/150?img=5', trend: 'down'),
      LeaderboardUser(rank: 4, name: 'Paul', score: 1241, imageUrl: 'https://i.pravatar.cc/150?img=8', trend: 'up'),
      LeaderboardUser(rank: 5, name: 'Robert', score: 1051, imageUrl: 'https://i.pravatar.cc/150?img=12', trend: 'neutral'),
      LeaderboardUser(rank: 6, name: 'Selvi', score: 953, imageUrl: 'https://i.pravatar.cc/150?img=20', trend: 'up'),
      LeaderboardUser(rank: 7, name: 'layla', score: 943, imageUrl: 'https://i.pravatar.cc/150?img=25', trend: 'neutral'),
      LeaderboardUser(rank: 8, name: 'Sovia', score: 914, imageUrl: 'https://i.pravatar.cc/150?img=30', trend: 'down'),
    ],
    'Bulan': [
      LeaderboardUser(rank: 1, name: 'Sarah', score: 15420, imageUrl: 'https://i.pravatar.cc/150?img=10', trend: 'up'),
      LeaderboardUser(rank: 2, name: 'Ahmad', score: 14890, imageUrl: 'https://i.pravatar.cc/150?img=13', trend: 'up'),
      LeaderboardUser(rank: 3, name: 'Dewi', score: 13765, imageUrl: 'https://i.pravatar.cc/150?img=45', trend: 'down'),
      LeaderboardUser(rank: 4, name: 'Iman', score: 12340, imageUrl: 'https://i.pravatar.cc/150?img=1', trend: 'down'),
      LeaderboardUser(rank: 5, name: 'Reza', score: 11890, imageUrl: 'https://i.pravatar.cc/150?img=15', trend: 'up'),
      LeaderboardUser(rank: 6, name: 'Linda', score: 10567, imageUrl: 'https://i.pravatar.cc/150?img=47', trend: 'neutral'),
      LeaderboardUser(rank: 7, name: 'Budi', score: 9823, imageUrl: 'https://i.pravatar.cc/150?img=33', trend: 'up'),
      LeaderboardUser(rank: 8, name: 'Maya', score: 9156, imageUrl: 'https://i.pravatar.cc/150?img=48', trend: 'down'),
    ],
    'Tahun': [
      LeaderboardUser(rank: 1, name: 'Jennifer', score: 89450, imageUrl: 'https://i.pravatar.cc/150?img=24', trend: 'up'),
      LeaderboardUser(rank: 2, name: 'Michael', score: 87320, imageUrl: 'https://i.pravatar.cc/150?img=14', trend: 'neutral'),
      LeaderboardUser(rank: 3, name: 'Amanda', score: 84670, imageUrl: 'https://i.pravatar.cc/150?img=44', trend: 'up'),
      LeaderboardUser(rank: 4, name: 'David', score: 79540, imageUrl: 'https://i.pravatar.cc/150?img=51', trend: 'down'),
      LeaderboardUser(rank: 5, name: 'Sarah', score: 76890, imageUrl: 'https://i.pravatar.cc/150?img=10', trend: 'up'),
      LeaderboardUser(rank: 6, name: 'Christopher', score: 72140, imageUrl: 'https://i.pravatar.cc/150?img=52', trend: 'up'),
      LeaderboardUser(rank: 7, name: 'Jessica', score: 68970, imageUrl: 'https://i.pravatar.cc/150?img=40', trend: 'neutral'),
      LeaderboardUser(rank: 8, name: 'Daniel', score: 65230, imageUrl: 'https://i.pravatar.cc/150?img=53', trend: 'down'),
    ],
  };

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  List<LeaderboardUser> get currentLeaderboard => leaderboardData[selectedTab] ?? [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3D1A5F), // Purple background exact match
      body: SafeArea(
        child: Column(
          children: [
            /// CUSTOM APP BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    'Leaderboard',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.share_outlined, color: Colors.white, size: 24),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// TAB SELECTOR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(child: _buildTab('Hari')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildTab('Bulan')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildTab('Tahun')),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// TOP 3 PODIUM WITH CROWN
            SizedBox(
              height: 240,
              child: Stack(
                children: [
                  // Crown Icon
                  Positioned(
                    top: 10,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: 70,
                        height: 70,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFD700),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.emoji_events,
                          color: Color(0xFF3D1A5F),
                          size: 45,
                        ),
                      ),
                    ),
                  ),

                  // Three positions
                  Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // 2nd Place - Left
                        _buildPodiumPosition(
                          rank: currentLeaderboard[1].rank,
                          name: currentLeaderboard[1].name,
                          score: 'Skor ${currentLeaderboard[1].score}',
                          imageUrl: currentLeaderboard[1].imageUrl,
                          borderColor: const Color(0xFFE0E0E0),
                        ),

                        const SizedBox(width: 20),

                        // 1st Place - Center (Higher)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: _buildPodiumPosition(
                            rank: currentLeaderboard[0].rank,
                            name: currentLeaderboard[0].name,
                            score: 'Skor ${currentLeaderboard[0].score}',
                            imageUrl: currentLeaderboard[0].imageUrl,
                            borderColor: const Color(0xFFFFD700),
                            isFirst: true,
                          ),
                        ),

                        const SizedBox(width: 20),

                        // 3rd Place - Right
                        _buildPodiumPosition(
                          rank: currentLeaderboard[2].rank,
                          name: currentLeaderboard[2].name,
                          score: 'Skor ${currentLeaderboard[2].score}',
                          imageUrl: currentLeaderboard[2].imageUrl,
                          borderColor: const Color(0xFFFF8C42),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// SCROLLABLE LEADERBOARD LIST - ULTRA SMOOTH NO JUMP
            Expanded(
              child: NotificationListener<OverscrollIndicatorNotification>(
                onNotification: (notification) {
                  notification.disallowIndicator();
                  return true;
                },
                child: ScrollConfiguration(
                  behavior: SmoothScrollBehavior(),
                  child: CustomScrollView(
                    controller: _scrollController,
                    physics: const CustomScrollPhysics(),
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              return RepaintBoundary(
                                child: _buildListItem(index),
                              );
                            },
                            childCount: currentLeaderboard.length,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListItem(int index) {
    final user = currentLeaderboard[index];
    
    Color backgroundColor;
    Color textColor;
    Color iconColor;
    
    // Set colors based on rank
    if (user.rank == 1) {
      backgroundColor = const Color(0xFFFFEB3B);
      textColor = Colors.black;
      iconColor = Colors.black;
    } else if (user.rank == 2) {
      backgroundColor = Colors.white;
      textColor = Colors.black;
      iconColor = Colors.black;
    } else if (user.rank == 3) {
      backgroundColor = const Color(0xFFFF8C42);
      textColor = Colors.white;
      iconColor = Colors.white;
    } else {
      backgroundColor = Colors.transparent;
      textColor = Colors.white;
      // Set icon color based on trend
      if (user.trend == 'up') {
        iconColor = Colors.green;
      } else if (user.trend == 'down') {
        iconColor = Colors.red;
      } else {
        iconColor = Colors.white54;
      }
    }
    
    return Padding(
      padding: EdgeInsets.only(
        bottom: index == currentLeaderboard.length - 1 ? 30 : 10,
      ),
      child: _buildRankItem(
        rank: user.rank,
        name: user.name,
        score: '${user.score} Skor${user.rank > 3 ? '.' : ''}',
        imageUrl: user.imageUrl,
        trend: user.trend,
        backgroundColor: backgroundColor,
        textColor: textColor,
        iconColor: iconColor,
      ),
    );
  }

  Widget _buildTab(String title) {
    final isSelected = selectedTab == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = title;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF5D3A7F)
              : const Color(0xFF4A2565),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPodiumPosition({
    required int rank,
    required String name,
    required String score,
    required String imageUrl,
    required Color borderColor,
    bool isFirst = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: isFirst ? 85 : 70,
              height: isFirst ? 85 : 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: borderColor,
                  width: isFirst ? 5 : 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: borderColor.withOpacity(0.4),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: CircleAvatar(
                backgroundImage: NetworkImage(imageUrl),
              ),
            ),
            Positioned(
              bottom: -5,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: isFirst ? 32 : 26,
                  height: isFirst ? 32 : 26,
                  decoration: BoxDecoration(
                    color: borderColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF3D1A5F),
                      width: 3,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '$rank',
                      style: TextStyle(
                        color: rank == 1 ? Colors.black : Colors.white,
                        fontSize: isFirst ? 16 : 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          name,
          style: TextStyle(
            color: Colors.white,
            fontSize: isFirst ? 16 : 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          score,
          style: TextStyle(
            color: Colors.white70,
            fontSize: isFirst ? 13 : 12,
          ),
        ),
      ],
    );
  }

  Widget _buildRankItem({
    required int rank,
    required String name,
    required String score,
    required String imageUrl,
    required String trend,
    required Color backgroundColor,
    required Color textColor,
    required Color iconColor,
  }) {
    IconData trendIcon;
    if (trend == 'up') {
      trendIcon = Icons.keyboard_arrow_up;
    } else if (trend == 'down') {
      trendIcon = Icons.keyboard_arrow_down;
    } else {
      trendIcon = Icons.remove;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Icon(
            trendIcon,
            color: iconColor,
            size: 22,
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 16,
            child: Text(
              '$rank',
              style: TextStyle(
                color: textColor,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 12),
          CircleAvatar(
            radius: 22,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            score,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// ULTRA SMOOTH SCROLL BEHAVIOR
class SmoothScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const CustomScrollPhysics();
  }

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }

  @override
  Widget buildScrollbar(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}

/// CUSTOM SCROLL PHYSICS FOR BUTTERY SMOOTH SCROLLING
class CustomScrollPhysics extends ScrollPhysics {
  const CustomScrollPhysics({super.parent});

  @override
  CustomScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return CustomScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  double get minFlingVelocity => 50.0;

  @override
  double get maxFlingVelocity => 8000.0;

  @override
  double get minFlingDistance => 25.0;

  @override
  double get dragStartDistanceMotionThreshold => 3.5;

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) {
    final tolerance = toleranceFor(position);
    
    if (velocity.abs() >= tolerance.velocity || position.outOfRange) {
      return BouncingScrollSimulation(
        spring: spring,
        position: position.pixels,
        velocity: velocity,
        leadingExtent: position.minScrollExtent,
        trailingExtent: position.maxScrollExtent,
        tolerance: tolerance,
      );
    }
    return null;
  }

  @override
  SpringDescription get spring => const SpringDescription(
        mass: 0.5,
        stiffness: 100.0,
        damping: 1.0,
      );

  @override
  double get frictionFactor => 0.0015;

  @override
  double applyPhysicsToUserOffset(ScrollMetrics position, double offset) {
    if (position.outOfRange) {
      final double overscrollPastStart = 
          (position.pixels - position.minScrollExtent).clamp(double.negativeInfinity, 0.0);
      final double overscrollPastEnd = 
          (position.pixels - position.maxScrollExtent).clamp(0.0, double.infinity);
      final double overscroll = overscrollPastStart + overscrollPastEnd;
      
      final bool easing = (overscroll < 0.0 && offset < 0.0) || 
                          (overscroll > 0.0 && offset > 0.0);
      
      final double friction = easing ? frictionFactor : frictionFactor * 2.0;
      final double direction = offset.sign;
      
      return direction * _applyFriction(overscroll.abs(), offset.abs(), friction);
    }
    return offset;
  }

  static double _applyFriction(double extentOutside, double absDelta, double gamma) {
    return absDelta * 0.52 * pow(1 - gamma, 3);
  }
}

double pow(double base, int exponent) {
  double result = 1.0;
  for (int i = 0; i < exponent; i++) {
    result *= base;
  }
  return result;
}