import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/01_quiz_play/presentation/screens/quiz_list_page.dart';
import '../widgets/bottom_nav_bar.dart';

// ---------------- HEADER SECTION ----------------

class _HeaderSection extends StatelessWidget {
  final String userName;

  const _HeaderSection({required this.userName});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Hello $userName !',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E272E),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Nice to see you again',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF808e9b),
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: const Icon(
            Icons.notifications_none,
            color: Color(0xFF1E272E),
            size: 28,
          ),
        ),
      ],
    );
  }
}

// ---------------- HOME PAGE ----------------

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final userName = auth.user?.name ?? "Kid";

    return Scaffold(
      body: SafeArea(
        bottom: true,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 60, bottom: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // --- Header Section ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: _HeaderSection(userName: userName),
              ),
              const SizedBox(height: 25),

              // --- XP Progress Card ---
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: _XPProgressCard(),
              ),
              const SizedBox(height: 30),

              // --- Featured Categories ---
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  'Featured Categories',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E272E),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              const _CategoryGrid(),
              const SizedBox(height: 30),

              // --- Available Quizzes ---
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  'Available Quizzes',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E272E),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // QUIZ CARDS
              const _QuizCard(
                imageColor: Color(0xFFFFD700),
                quizTitle: 'Animal Basics',
                quizSubtitle: 'Learn to recognize common animals.',
                level: 1,
                questions: 8,
                xpReward: 100,
              ),
              const _QuizCard(
                imageColor: Color(0xFF4CAF50),
                quizTitle: 'Wildlife Wonders',
                quizSubtitle: 'Discover wild animals from rivers.',
                level: 2,
                questions: 10,
                xpReward: 150,
              ),
              const _QuizCard(
                imageColor: Color(0xFFFF69B4),
                quizTitle: 'Animal Habitats',
                quizSubtitle: 'Match the animal with the place.',
                level: 3,
                questions: 12,
                xpReward: 120,
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: CameraFab(
        onPressed: () {
          debugPrint("Camera FAB pressed");
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: EcoKidsBottomNavBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}

// ---------------- XP CARD ----------------

class _XPProgressCard extends StatelessWidget {
  const _XPProgressCard();

  @override
  Widget build(BuildContext context) {
    const int currentXp = 280;
    const int level2Start = 200;
    const int level3Start = 500;

    final double progress =
    ((currentXp - level2Start) / (level3Start - level2Start))
        .clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFD700).withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFF8C00),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.flash_on,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  '$currentXp XP Points',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E272E),
                  ),
                ),
                const SizedBox(height: 8),
                Stack(
                  children: [
                    Container(
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: progress,
                      child: Container(
                        height: 10,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFD700),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Level 2',
                      style: TextStyle(fontSize: 12, color: Color(0xFF808e9b)),
                    ),
                    Text(
                      'Level 3',
                      style: TextStyle(fontSize: 12, color: Color(0xFF808e9b)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- CATEGORY GRID ----------------

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid();

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'icon': Icons.pets, 'label': 'Animals', 'color': const Color(0xFFE55A38)},
      {'icon': Icons.filter_hdr, 'label': 'Seasons', 'color': const Color(0xFF795548)},
      {'icon': Icons.eco, 'label': 'Ecosystems', 'color': const Color(0xFFF9A825)},
      {'icon': Icons.public, 'label': 'Sky & Space', 'color': const Color(0xFF03A9F4)},
    ];

    return SizedBox(
      height: 120,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 15),
        itemBuilder: (context, index) {
          final category = categories[index];
          return _CategoryItem(
            icon: category['icon'] as IconData,
            label: category['label'] as String,
            color: category['color'] as Color,
          );
        },
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _CategoryItem({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => QuizListPage(categoryName: label),
          ),
        );
      },
      child: Column(
        children: <Widget>[
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(35),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 35),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF1E272E),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- QUIZ CARD ----------------

class _QuizCard extends StatelessWidget {
  final Color imageColor;
  final String quizTitle;
  final String quizSubtitle;
  final int level;
  final int questions;
  final int xpReward;

  const _QuizCard({
    required this.imageColor,
    required this.quizTitle,
    required this.quizSubtitle,
    required this.level,
    required this.questions,
    required this.xpReward,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: <Widget>[
              Stack(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: imageColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Icon(Icons.brightness_5, color: imageColor, size: 40),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$questions Qs',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      quizTitle,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E272E),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      quizSubtitle,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF808e9b),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        const Icon(Icons.star, color: Color(0xFFFFD700), size: 16),
                        const SizedBox(width: 4),
                        Text(
                          'Level $level',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF808e9b),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.flare, color: Color(0xFFFF8C00), size: 16),
                        const SizedBox(width: 4),
                        Text(
                          '+$xpReward XP',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF808e9b),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
