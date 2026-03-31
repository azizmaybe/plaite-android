import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class SavedMealPlan {
  final String id;
  final MealPlan plan;
  final DateTime savedAt;

  SavedMealPlan({
    required this.id,
    required this.plan,
    required this.savedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'plan': plan.toJson(),
      'savedAt': savedAt.toIso8601String(),
    };
  }

  factory SavedMealPlan.fromJson(Map<String, dynamic> json) {
    return SavedMealPlan(
      id: json['id'] as String,
      plan: MealPlan.fromJson(json['plan'] as Map<String, dynamic>),
      savedAt: DateTime.parse(json['savedAt'] as String),
    );
  }
}

class StorageService extends ChangeNotifier {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  static const String _savedRecipesKey = 'plaite_saved_recipes';
  static const String _savedMealPlansKey = 'savedMealPlans';

  // MARK: - Saved Recipes

  Future<List<Recipe>> getSavedRecipes() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_savedRecipesKey);
    if (data == null) return [];
    final List<dynamic> jsonList = jsonDecode(data);
    return jsonList.map((j) => Recipe.fromJson(j as Map<String, dynamic>)).toList();
  }

  Future<List<Recipe>> getSavedRecipesAsync() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_savedRecipesKey);
    if (data == null) return [];
    final List<dynamic> jsonList = jsonDecode(data);
    return jsonList.map((j) => Recipe.fromJson(j as Map<String, dynamic>)).toList();
  }

  bool isRecipeSaved({required String id}) {
    // Synchronous check not possible with async SharedPreferences
    return false;
  }

  Future<bool> isRecipeSavedAsync({required String id}) async {
    final recipes = await getSavedRecipesAsync();
    return recipes.any((r) => r.id == id);
  }

  Future<void> saveRecipe(Recipe recipe) async {
    final prefs = await SharedPreferences.getInstance();
    final recipes = await getSavedRecipesAsync();

    if (!recipes.any((r) => r.id == recipe.id)) {
      recipes.add(recipe);
      final data = jsonEncode(recipes.map((r) => r.toJson()).toList());
      await prefs.setString(_savedRecipesKey, data);
      notifyListeners();

      // Notify other components
      // In Flutter, use events or streams for cross-component communication
    }
  }

  Future<void> removeRecipe({required String id}) async {
    final prefs = await SharedPreferences.getInstance();
    final recipes = await getSavedRecipesAsync();
    recipes.removeWhere((r) => r.id == id);
    final data = jsonEncode(recipes.map((r) => r.toJson()).toList());
    await prefs.setString(_savedRecipesKey, data);
    notifyListeners();
  }

  // MARK: - Saved Meal Plans

  Future<List<SavedMealPlan>> getSavedMealPlans() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_savedMealPlansKey);
    if (data == null) return [];
    final List<dynamic> jsonList = jsonDecode(data);
    return jsonList.map((j) => SavedMealPlan.fromJson(j as Map<String, dynamic>)).toList();
  }

  Future<void> saveMealPlan(MealPlan plan) async {
    final prefs = await SharedPreferences.getInstance();
    final plans = await getSavedMealPlans();

    if (!plans.any((p) => p.plan.breakfast.id == plan.breakfast.id)) {
      final savedPlan = SavedMealPlan(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        plan: plan,
        savedAt: DateTime.now(),
      );
      plans.add(savedPlan);
      final data = jsonEncode(plans.map((p) => p.toJson()).toList());
      await prefs.setString(_savedMealPlansKey, data);
      notifyListeners();
    }
  }

  Future<void> removeMealPlan({required String id}) async {
    final prefs = await SharedPreferences.getInstance();
    final plans = await getSavedMealPlans();
    plans.removeWhere((p) => p.id == id);
    final data = jsonEncode(plans.map((p) => p.toJson()).toList());
    await prefs.setString(_savedMealPlansKey, data);
    notifyListeners();
  }
}
