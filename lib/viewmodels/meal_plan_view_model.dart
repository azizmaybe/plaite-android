import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../services/services.dart';

class MealPlanViewModel extends ChangeNotifier {
  final APIService _apiService = APIService();

  MealPlan? _mealPlan;
  bool _isLoading = false;
  String? _errorMessage;
  List<String> _ingredients = [];
  int _servings = 2;
  bool _isDietary = false;
  String _language = 'en';

  // Getters
  MealPlan? get mealPlan => _mealPlan;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<String> get ingredients => _ingredients;
  int get servings => _servings;
  bool get isDietary => _isDietary;
  String get language => _language;

  // Setters with notify
  set ingredients(List<String> value) {
    _ingredients = value;
    notifyListeners();
  }

  set servings(int value) {
    _servings = value;
    notifyListeners();
  }

  set isDietary(bool value) {
    _isDietary = value;
    notifyListeners();
  }

  set language(String value) {
    _language = value;
    notifyListeners();
  }

  Future<void> generateMealPlan() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _mealPlan = await _apiService.generateMealPlan(
        ingredients: _ingredients,
        servings: _servings,
        target: CalorieGoal(
          calories: 2000,
          protein: 150,
          carbs: 200,
          fat: 65,
        ),
        cuisine: 'World',
        language: _language,
        isDietary: _isDietary,
      );
    } catch (e) {
      _errorMessage = e.toString();
      _mealPlan = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearMealPlan() {
    _mealPlan = null;
    _errorMessage = null;
    notifyListeners();
  }
}
