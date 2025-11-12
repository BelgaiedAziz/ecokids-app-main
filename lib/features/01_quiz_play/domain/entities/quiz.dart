import 'question.dart';

class QuizEntity {
  final String id;
  final String title;
  final String category;
  final String level;
  final List<QuestionEntity> questions;
  final int xpReward;

  QuizEntity({
    required this.id,
    required this.title,
    required this.category,
    required this.level,
    required this.questions,
    required this.xpReward,
  });
}
