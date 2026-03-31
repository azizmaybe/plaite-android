// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MealPlan _$MealPlanFromJson(Map<String, dynamic> json) => MealPlan(
  breakfast: Recipe.fromJson(json['breakfast'] as Map<String, dynamic>),
  lunch: Recipe.fromJson(json['lunch'] as Map<String, dynamic>),
  snack: Recipe.fromJson(json['snack'] as Map<String, dynamic>),
  dinner: Recipe.fromJson(json['dinner'] as Map<String, dynamic>),
  totalCalories: (json['totalCalories'] as num).toDouble(),
  totalProtein: (json['totalProtein'] as num).toDouble(),
  totalCarbs: (json['totalCarbs'] as num).toDouble(),
  totalFat: (json['totalFat'] as num).toDouble(),
);

Map<String, dynamic> _$MealPlanToJson(MealPlan instance) => <String, dynamic>{
  'breakfast': instance.breakfast,
  'lunch': instance.lunch,
  'snack': instance.snack,
  'dinner': instance.dinner,
  'totalCalories': instance.totalCalories,
  'totalProtein': instance.totalProtein,
  'totalCarbs': instance.totalCarbs,
  'totalFat': instance.totalFat,
};
