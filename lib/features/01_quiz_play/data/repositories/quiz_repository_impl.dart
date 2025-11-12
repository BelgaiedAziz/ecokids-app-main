import '../../domain/entities/quiz.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../datasources/firebase_quiz_datasource.dart';

class QuizRepositoryImpl implements QuizRepository {
  final FirebaseQuizDataSource dataSource;

  QuizRepositoryImpl(this.dataSource);

  @override
  Future<List<QuizEntity>> getQuizzesByCategory(String category) {
    return dataSource.fetchQuizzesByCategory(category);
  }
}
