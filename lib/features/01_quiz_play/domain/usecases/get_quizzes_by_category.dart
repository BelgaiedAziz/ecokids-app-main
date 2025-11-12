import '../entities/quiz.dart';
import '../repositories/quiz_repository.dart';

class GetQuizzesByCategory {
  final QuizRepository repository;

  GetQuizzesByCategory(this.repository);

  Future<List<QuizEntity>> call(String category) async {
    return await repository.getQuizzesByCategory(category);
  }
}
