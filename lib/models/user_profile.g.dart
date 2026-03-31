// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => UserProfile(
  age: (json['age'] as num).toInt(),
  weight: (json['weight'] as num).toDouble(),
  height: (json['height'] as num).toDouble(),
  gender: $enumDecode(_$GenderEnumMap, json['gender']),
  activityLevel: $enumDecode(_$ActivityLevelEnumMap, json['activityLevel']),
  goal: $enumDecode(_$GoalEnumMap, json['goal']),
);

Map<String, dynamic> _$UserProfileToJson(UserProfile instance) =>
    <String, dynamic>{
      'age': instance.age,
      'weight': instance.weight,
      'height': instance.height,
      'gender': _$GenderEnumMap[instance.gender]!,
      'activityLevel': _$ActivityLevelEnumMap[instance.activityLevel]!,
      'goal': _$GoalEnumMap[instance.goal]!,
    };

const _$GenderEnumMap = {Gender.male: 'male', Gender.female: 'female'};

const _$ActivityLevelEnumMap = {
  ActivityLevel.sedentary: 'sedentary',
  ActivityLevel.light: 'light',
  ActivityLevel.moderate: 'moderate',
  ActivityLevel.active: 'active',
  ActivityLevel.very: 'very',
};

const _$GoalEnumMap = {
  Goal.maintenance: 'maintenance',
  Goal.mildLoss: 'mildLoss',
  Goal.weightLoss: 'weightLoss',
  Goal.mildGain: 'mildGain',
  Goal.weightGain: 'weightGain',
};

CalorieGoal _$CalorieGoalFromJson(Map<String, dynamic> json) => CalorieGoal(
  calories: (json['calories'] as num).toDouble(),
  protein: (json['protein'] as num).toDouble(),
  carbs: (json['carbs'] as num).toDouble(),
  fat: (json['fat'] as num).toDouble(),
);

Map<String, dynamic> _$CalorieGoalToJson(CalorieGoal instance) =>
    <String, dynamic>{
      'calories': instance.calories,
      'protein': instance.protein,
      'carbs': instance.carbs,
      'fat': instance.fat,
    };
