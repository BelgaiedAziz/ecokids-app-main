import 'option.dart';

class QuestionEntity {
  final String id;
  final String text;
  final String? imageUrl;
  final List<OptionEntity> options;
  final int order;

  QuestionEntity({
    required this.id,
    required this.text,
    required this.options,
    this.imageUrl,
    required this.order,
  });
}
