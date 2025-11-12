import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/quiz.dart';
import 'question_model.dart';

class QuizModel {
  final String id;
  final String title;
  final String category;
  final String level;
  final int xpReward;
  final List<QuestionModel> questions;

  QuizModel({
    required this.id,
    required this.title,
    required this.category,
    required this.level,
    required this.xpReward,
    required this.questions,
  });

  factory QuizModel.fromMap(Map<String, dynamic> map) {
    return QuizModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      category: map['category'] ?? '',
      level: map['level'] ?? '',
      xpReward: map['xpReward'] ?? 0,
      questions: (map['questions'] as List)
          .map((q) => QuestionModel.fromMap(Map<String, dynamic>.from(q)))
          .toList(),
    );
  }

  // ✅ AJOUT — pour corriger l'erreur "fromFirestore isn't defined"
  factory QuizModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return QuizModel(
      id: doc.id, // on récupère l'id du document Firestore
      title: data['title'] ?? '',
      category: data['category'] ?? '',
      level: data['level'] ?? '',
      xpReward: data['xpReward'] ?? 0,
      questions: (data['questions'] as List)
          .map((q) => QuestionModel.fromMap(Map<String, dynamic>.from(q)))
          .toList(),
    );
  }
  // ✅ Fin de l'ajout

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'level': level,
      'xpReward': xpReward,
      'questions': questions.map((q) => q.toMap()).toList(),
    };
  }

  QuizEntity toEntity() => QuizEntity(
    id: id,
    title: title,
    category: category,
    level: level,
    xpReward: xpReward,
    questions: questions.map((q) => q.toEntity()).toList(),
  );

  factory QuizModel.fromEntity(QuizEntity entity) {
    return QuizModel(
      id: entity.id,
      title: entity.title,
      category: entity.category,
      level: entity.level,
      xpReward: entity.xpReward,
      questions: entity.questions.map((q) => QuestionModel.fromEntity(q)).toList(),
    );
  }
}
