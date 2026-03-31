import 'package:json_annotation/json_annotation.dart';

part 'user_profile.g.dart';

enum Gender { male, female }

enum ActivityLevel { sedentary, light, moderate, active, very }

enum Goal { maintenance, mildLoss, weightLoss, mildGain, weightGain }

@JsonSerializable()
class UserProfile {
  final int age;
  final double weight;
  final double height;
  final Gender gender;
  final ActivityLevel activityLevel;
  final Goal goal;

  UserProfile({
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
    required this.activityLevel,
    required this.goal,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) => _$UserProfileFromJson(json);
  Map<String, dynamic> toJson() => _$UserProfileToJson(this);
}

@JsonSerializable()
class CalorieGoal {
  final double calories;
  final double protein;
  final double carbs;
  final double fat;

  CalorieGoal({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  factory CalorieGoal.fromJson(Map<String, dynamic> json) => _$CalorieGoalFromJson(json);
  Map<String, dynamic> toJson() => _$CalorieGoalToJson(this);
}
