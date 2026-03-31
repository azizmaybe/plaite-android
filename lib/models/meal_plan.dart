import 'package:json_annotation/json_annotation.dart';
import 'recipe.dart';

part 'meal_plan.g.dart';

@JsonSerializable()
class MealPlan {
  final Recipe breakfast;
  final Recipe lunch;
  final Recipe snack;
  final Recipe dinner;
  final double totalCalories;
  final double totalProtein;
  final double totalCarbs;
  final double totalFat;

  MealPlan({
    required this.breakfast,
    required this.lunch,
    required this.snack,
    required this.dinner,
    required this.totalCalories,
    required this.totalProtein,
    required this.totalCarbs,
    required this.totalFat,
  });

  factory MealPlan.fromJson(Map<String, dynamic> json) => _$MealPlanFromJson(json);
  Map<String, dynamic> toJson() => _$MealPlanToJson(this);
}
