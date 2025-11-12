import 'package:flutter/material.dart';

class QuizListPage extends StatefulWidget {
  final String categoryName;

  const QuizListPage({super.key, required this.categoryName});

  @override
  State<QuizListPage> createState() => _QuizListPageState();
}

class _QuizListPageState extends State<QuizListPage> {
  int currentIndex = 0;
  int score = 0;

  // --- Mock Questions ---
  final List<Map<String, dynamic>> questions = [
    {
      'text': 'What animal has black and white stripes?',
      'imageUrl': 'https://img.freepik.com/free-vector/cute-zebra-cartoon-animal-character_1308-149417.jpg?semt=ais_hybrid&w=740&q=80', // Image plus proche du style illustré
      'options': [
        {'id': 'A', 'text': 'Horse', 'isCorrect': false},
        {'id': 'B', 'text': 'Cow', 'isCorrect': false},
        {'id': 'C', 'text': 'Donkey', 'isCorrect': false},
        {'id': 'D', 'text': 'Zebra', 'isCorrect': true},
      ],
    },
    {
      'text': 'Which one is a big cat?',
      'imageUrl': 'https://www.shutterstock.com/image-vector/cartoon-happy-lion-isolated-on-600nw-675125593.jpg',
      'options': [
        {'id': 'A', 'text': 'Elephant', 'isCorrect': false},
        {'id': 'B', 'text': 'Lion', 'isCorrect': true},
        {'id': 'C', 'text': 'Giraffe', 'isCorrect': false},
        {'id': 'D', 'text': 'Zebra', 'isCorrect': false},
      ],
    },
  ];

  String? selectedOptionId;
  bool answered = false;

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentIndex];
    final totalQuestions = questions.length;
    // Utiliser la valeur de l'image (60%) pour le premier affichage
    final progressValue = currentIndex == 0 ? 0.5 : (currentIndex + 1) / totalQuestions;
    final progressPercent = (progressValue * 100).round();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // --- HEADER ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.close, color: Colors.black, size: 28),
                  ),
                  const Spacer(),
                  _progressRing(progressPercent),
                  const SizedBox(width: 20),
                  _xpBox(30),
                ],
              ),
            ),

            // --- QUESTION CARD CONTENT ---
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Image avec des bords arrondis pour l'aspect visuel
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      child: Image.network(
                        currentQuestion['imageUrl'],
                        height: 200, // Légèrement plus grande pour correspondre
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 24.0, left: 16, right: 16, bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            // Ajustement du style pour correspondre à l'image
                            'Question ${currentIndex + 1} of $totalQuestions',
                            style: TextStyle(
                              fontWeight: FontWeight.w500, // Moins gras
                              fontSize: 16, // Plus petit
                              color: Colors.grey.shade600, // Couleur plus douce
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            currentQuestion['text'],
                            style: const TextStyle(
                              fontSize: 24, // Plus grand
                              fontWeight: FontWeight.bold, // Bien gras
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Column(
                            // Les options n'ont pas de marges verticales importantes dans l'image
                            children: (currentQuestion['options'] as List)
                                .map((opt) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: _buildOption(opt),
                            ))
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // --- BOTTOM Next Question BUTTON ---
            // Le bouton est dans un container qui est lui-même le fond de la barre
            Container(
              // Suppression des ombres pour l'aspect plus plat de l'image
              padding: const EdgeInsets.only(left: 16, right: 16, top: 10, bottom: 30),
              color: Colors.white,
              child: ElevatedButton(
                onPressed: answered ? _nextQuestion : null,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(60), // Plus grand
                  // La couleur correspond au bleu dans l'image
                  backgroundColor: answered ? const Color(0xFF1E88E5) : Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15), // Coins plus arrondis
                  ),
                  elevation: 0,
                ),
                child: Text(
                  // Le texte est "Next question" dans l'image
                  'Next question',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: answered ? Colors.white : Colors.grey.shade600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET HELPERS ---
  // Modifié pour un simple 'x' sans fond
  Widget _circleIcon(IconData icon,
      {VoidCallback? onTap,
        Color bgColor = Colors.transparent,
        Color iconColor = Colors.black}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4), // Petit padding pour la zone de clic
        child: Icon(icon, color: iconColor, size: 28),
      ),
    );
  }

  // Modifié pour correspondre au style de l'XP
  Widget _xpBox(int xp) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.transparent), // Pas de bordure apparente
      ),
      child: Row(
        children: [
          // Icône dans l'image est un 'person' plus petit et de couleur bleu
          const Icon(Icons.person, size: 20, color: Color(0xFF1E88E5)),
          const SizedBox(width: 4),
          Text('$xp XP',
              style: const TextStyle(
                  color: Color(0xFF1E88E5), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // Modifié pour correspondre à la bague de progression
  Widget _progressRing(int percent) {
    return SizedBox(
      width: 40,
      height: 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // La progression est un indicateur de cercle plus simple
          SizedBox(
            width: 40,
            height: 40,
            child: CircularProgressIndicator(
              value: percent / 100,
              strokeWidth: 4,
              backgroundColor: Colors.grey.shade300,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1E88E5)),
            ),
          ),
          Text(
            '$percent%',
            style: const TextStyle(
                fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF1E88E5)),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(Map<String, dynamic> option) {
    final isSelected = selectedOptionId == option['id'];
    final isCorrect = option['isCorrect'] == true;

    Color containerColor = Colors.white;
    Color borderColor = Colors.grey.shade300;
    Widget? rightIcon;

    // Définition de l'icône de sélection (le cercle blanc à droite)
    Widget selectionIndicator = Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected && !answered
              ? Colors.grey.shade700 // Plus foncé si sélectionné mais non répondu
              : Colors.grey.shade400,
          width: 2,
        ),
        color: Colors.white,
      ),
      child: isSelected && !answered
          ? Center(
        child: Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey.shade700,
          ),
        ),
      )
          : null,
    );

    // Style pour l'état "répondu"
    if (answered) {
      if (isCorrect) {
        // Option correcte
        containerColor = isSelected ? const Color(0xFFD4EDDA) : Colors.white; // Légère couleur verte
        borderColor = const Color(0xFF28A745); // Bordure verte
        rightIcon = const Icon(Icons.check_circle, color: Color(0xFF28A745));
        selectionIndicator = const Icon(Icons.check_circle, color: Colors.white); // Icône de validation
        if (isSelected) {
          // Si c'est la bonne réponse sélectionnée, utiliser le style vert
          containerColor = const Color(0xFF28A745);
        } else {
          // Si c'est l'option correcte non sélectionnée, on ne fait rien de spécial selon l'image
          containerColor = Colors.white;
        }

      } else if (isSelected && !isCorrect) {
        // Option sélectionnée mais incorrecte
        containerColor = const Color(0xFFF8D7DA); // Rouge clair
        borderColor = const Color(0xFFDC3545); // Bordure rouge
        rightIcon = const Icon(Icons.close, color: Color(0xFFDC3545));
        selectionIndicator = const Icon(Icons.close, color: Colors.white);
        containerColor = const Color(0xFFDC3545); // La sélection incorrecte est en rouge dans l'image
      }

    }


    return GestureDetector(
      onTap: answered
          ? null
          : () {
        setState(() {
          selectedOptionId = option['id'];
          answered = true;
          if (isCorrect) score++;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 16),
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(15), // Coins très arrondis
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          children: [
            // Le bloc lettre coloré
            Container(
              width: 35, // Plus petit
              height: 35, // Plus petit
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _getLetterColor(option['id']),
                borderRadius: BorderRadius.circular(10), // Coins arrondis
              ),
              child: Text(
                option['id'],
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  option['text'],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600, // Plus de poids
                    color: answered && isCorrect && isSelected
                        ? Colors.white // Texte blanc si bonne réponse (Zebra)
                        : Colors.black,
                  ),
                ),
              ),
            ),
            // Indicateur de sélection
            // L'image utilise un indicateur de sélection spécifique
            SizedBox(
              width: 30,
              child: answered && isCorrect && isSelected && option['id'] == 'D'
                  ? selectionIndicator // Utiliser l'icône de vérification sur l'option "Zebra"
                  : (answered && isCorrect && !isSelected) // L'option correcte non sélectionnée
                  ? null // Ne rien afficher sur l'option correcte non sélectionnée
                  : (answered && !isCorrect && isSelected)
                  ? null // Ne rien afficher sur l'option incorrecte sélectionnée (dans ce style, l'icône est absente)
                  : selectionIndicator, // Afficher le cercle radio par défaut
            ),
          ],
        ),
      ),
    );
  }

  // Les couleurs des lettres des options dans l'image sont plus vives et n'utilisent pas la couleur du contenant.
  Color _getLetterColor(String id) {
    switch (id) {
      case 'A':
        return const Color(0xFF5AC6FF); // Bleu clair
      case 'B':
        return const Color(0xFFFF9500); // Orange
      case 'C':
        return const Color(0xFFFFC337); // Jaune
      case 'D':
        return const Color(0xFF1E88E5); // Bleu principal
      default:
        return Colors.grey;
    }
  }

  void _nextQuestion() {
    setState(() {
      if (currentIndex < questions.length - 1) {
        currentIndex++;
        selectedOptionId = null;
        answered = false;
      } else {
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text('Quiz Completed! 🎉'),
        content: Text('Your score is $score / ${questions.length}'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }
}