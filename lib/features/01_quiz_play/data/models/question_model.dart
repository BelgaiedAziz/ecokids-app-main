import '../../domain/entities/question.dart';
import 'option_model.dart';

class QuestionModel {
  final String id;
  final String text;
  final String? imageUrl;
  final List<OptionModel> options;
  final int order;

  QuestionModel({
    required this.id,
    required this.text,
    required this.options,
    this.imageUrl,
    required this.order,
  });

  factory QuestionModel.fromMap(Map<String, dynamic> map) {
    return QuestionModel(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
      imageUrl: map['imageUrl'],
      order: map['order'] ?? 0,
      options: (map['options'] as List)
          .map((opt) => OptionModel.fromMap(Map<String, dynamic>.from(opt)))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'imageUrl': imageUrl,
      'order': order,
      'options': options.map((e) => e.toMap()).toList(),
    };
  }

  QuestionEntity toEntity() => QuestionEntity(
    id: id,
    text: text,
    imageUrl: imageUrl,
    options: options.map((e) => e.toEntity()).toList(),
    order: order,
  );

  factory QuestionModel.fromEntity(QuestionEntity entity) {
    return QuestionModel(
      id: entity.id,
      text: entity.text,
      imageUrl: entity.imageUrl,
      options: entity.options.map((e) => OptionModel.fromEntity(e)).toList(),
      order: entity.order,
    );
  }
}
