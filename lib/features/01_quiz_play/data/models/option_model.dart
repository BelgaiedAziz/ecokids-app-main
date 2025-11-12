import '../../domain/entities/option.dart';

class OptionModel {
  final String id;
  final String text;
  final bool isCorrect;

  OptionModel({
    required this.id,
    required this.text,
    required this.isCorrect,
  });

  factory OptionModel.fromMap(Map<String, dynamic> map) {
    return OptionModel(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
      isCorrect: map['isCorrect'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'isCorrect': isCorrect,
    };
  }

  OptionEntity toEntity() => OptionEntity(
    id: id,
    text: text,
    isCorrect: isCorrect,
  );

  factory OptionModel.fromEntity(OptionEntity entity) {
    return OptionModel(
      id: entity.id,
      text: entity.text,
      isCorrect: entity.isCorrect,
    );
  }
}
