import '../entities/quiz.dart';

abstract class QuizRepository {
  Future<List<QuizEntity>> getQuizzesByCategory(String category);
}
