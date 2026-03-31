import 'package:json_annotation/json_annotation.dart';
import 'ingredient.dart';

part 'recipe.g.dart';

@JsonSerializable()
class Recipe {
  final String id;
  final String name;
  final String description;
  final int cookingTime;
  final int servings;
  final List<Ingredient> ingredients;
  final List<String> instructions;
  final String funFact;
  final String emoji;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final String? country;
  final String? countryCode;

  Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.cookingTime,
    required this.servings,
    required this.ingredients,
    required this.instructions,
    required this.funFact,
    required this.emoji,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    this.country,
    this.countryCode,
  });

  String get accessibilityLabel => '$name, $cookingTime minutes cooking time. $calories calories.';

  factory Recipe.fromJson(Map<String, dynamic> json) => _$RecipeFromJson(json);
  Map<String, dynamic> toJson() => _$RecipeToJson(this);
}
