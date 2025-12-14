import 'package:json_annotation/json_annotation.dart';

part 'quote_model.g.dart';

@JsonSerializable()
class QuoteModel {
  QuoteModel({
    required this.createdAt,
    required this.author,
    required this.content,
    required this.id,
  });

  final DateTime? createdAt;
  final String? author;
  final String? content;
  final String? id;

  QuoteModel copyWith({
    DateTime? createdAt,
    String? author,
    String? content,
    String? id,
  }) {
    return QuoteModel(
      createdAt: createdAt ?? this.createdAt,
      author: author ?? this.author,
      content: content ?? this.content,
      id: id ?? this.id,
    );
  }

  factory QuoteModel.fromJson(Map<String, dynamic> json) =>
      _$QuoteModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuoteModelToJson(this);
}
