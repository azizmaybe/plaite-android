import 'package:json_annotation/json_annotation.dart';
import 'package:uuid/uuid.dart';

part 'ingredient.g.dart';

@JsonSerializable()
class Ingredient {
  final String id;
  final String name;
  final String amount;
  final double protein;
  final double carbs;
  final double fat;

  Ingredient({
    String? id,
    required this.name,
    required this.amount,
    required this.protein,
    required this.carbs,
    required this.fat,
  }) : id = id ?? const Uuid().v4();

  factory Ingredient.fromJson(Map<String, dynamic> json) => _$IngredientFromJson(json);
  Map<String, dynamic> toJson() => _$IngredientToJson(this);
}
