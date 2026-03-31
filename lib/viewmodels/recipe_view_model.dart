import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../services/services.dart';

class RecipeViewModel extends ChangeNotifier {
  final APIService _apiService = APIService();

  List<Recipe> _recipes = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _selectedCuisine = 'World';
  List<String> _ingredients = [];
  int _servings = 2;
  bool _isDietary = false;
  bool _isSweet = false;
  String _language = 'en';

  // Getters
  List<Recipe> get recipes => _recipes;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedCuisine => _selectedCuisine;
  List<String> get ingredients => _ingredients;
  int get servings => _servings;
  bool get isDietary => _isDietary;
  bool get isSweet => _isSweet;
  String get language => _language;

  // Setters with notify
  set selectedCuisine(String value) {
    _selectedCuisine = value;
    notifyListeners();
  }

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

  set isSweet(bool value) {
    _isSweet = value;
    notifyListeners();
  }

  set language(String value) {
    _language = value;
    notifyListeners();
  }

  Future<void> generateRecipes() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _recipes = await _apiService.generateRecipes(
        ingredients: _ingredients,
        cuisine: _selectedCuisine,
        servings: _servings,
        isDietary: _isDietary,
        isSweet: _isSweet,
        language: _language,
      );
    } catch (e) {
      _errorMessage = e.toString();
      _recipes = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void addIngredient(String ingredient) {
    if (!_ingredients.contains(ingredient)) {
      _ingredients.add(ingredient);
      notifyListeners();
    }
  }

  void removeIngredient(String ingredient) {
    _ingredients.remove(ingredient);
    notifyListeners();
  }

  void clearIngredients() {
    _ingredients.clear();
    notifyListeners();
  }

  void clearRecipes() {
    _recipes = [];
    _errorMessage = null;
    notifyListeners();
  }
}
