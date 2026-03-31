// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Recipe _$RecipeFromJson(Map<String, dynamic> json) => Recipe(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  cookingTime: (json['cookingTime'] as num).toInt(),
  servings: (json['servings'] as num).toInt(),
  ingredients: (json['ingredients'] as List<dynamic>)
      .map((e) => Ingredient.fromJson(e as Map<String, dynamic>))
      .toList(),
  instructions: (json['instructions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  funFact: json['funFact'] as String,
  emoji: json['emoji'] as String,
  calories: (json['calories'] as num).toDouble(),
  protein: (json['protein'] as num).toDouble(),
  carbs: (json['carbs'] as num).toDouble(),
  fat: (json['fat'] as num).toDouble(),
  country: json['country'] as String?,
  countryCode: json['countryCode'] as String?,
);

Map<String, dynamic> _$RecipeToJson(Recipe instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'cookingTime': instance.cookingTime,
  'servings': instance.servings,
  'ingredients': instance.ingredients,
  'instructions': instance.instructions,
  'funFact': instance.funFact,
  'emoji': instance.emoji,
  'calories': instance.calories,
  'protein': instance.protein,
  'carbs': instance.carbs,
  'fat': instance.fat,
  'country': instance.country,
  'countryCode': instance.countryCode,
};
