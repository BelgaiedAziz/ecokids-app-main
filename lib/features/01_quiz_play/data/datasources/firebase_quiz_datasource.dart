import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/quiz.dart';
import '../models/quiz_model.dart';

class FirebaseQuizDataSource {
  final FirebaseFirestore firestore;

  FirebaseQuizDataSource(this.firestore);

  Future<List<QuizEntity>> fetchQuizzesByCategory(String category) async {
    final snapshot = await firestore
        .collection('quizzes')
        .where('category', isEqualTo: category)
        .get();

    return snapshot.docs.map((doc) => QuizModel.fromFirestore(doc).toEntity()).toList();
  }
}
