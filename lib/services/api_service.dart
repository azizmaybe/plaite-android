import 'dart:convert';
import 'package:http/http.dart' as http;
import 'backend_config.dart';
import 'api_error.dart';
import '../models/models.dart';

class APIService {
  static final APIService _instance = APIService._internal();
  factory APIService() => _instance;
  APIService._internal();

  final String _baseURL = BackendConfig.authBaseURL + '/api';
  final http.Client _client = http.Client();

  // Rate limiting protection
  DateTime? _lastRequestTime;
  static const double _minimumRequestInterval = 0.5; // 500ms between requests

  // Request timeout settings
  static const Duration _requestTimeout = Duration(seconds: 30);

  // MARK: - Rate Limiting
  void _checkRateLimit() {
    if (_lastRequestTime != null) {
      final elapsed = DateTime.now().difference(_lastRequestTime!).inMilliseconds / 1000.0;
      if (elapsed < _minimumRequestInterval) {
        throw APIException(
          type: APIErrorType.rateLimited,
          message: 'Too many requests',
        );
      }
    }
    _lastRequestTime = DateTime.now();
  }

  // MARK: - Generic Request Handler
  Future<T> _performRequest<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    required T Function(Map<String, dynamic>) fromJson,
  }) async {
    // Client-side rate limiting
    _checkRateLimit();

    final url = Uri.parse('$_baseURL$endpoint');

    // Validate URL scheme is HTTPS
    if (url.scheme != 'https') {
      throw APIException(
        type: APIErrorType.securityError,
        message: 'Only HTTPS connections are allowed.',
      );
    }

    // Security Headers
    final headers = {
      'Content-Type': 'application/json',
      'Cache-Control': 'no-store, no-cache, must-revalidate',
      'X-Content-Type-Options': 'nosniff',
      'User-Agent': 'PlaiteFlutter/1.0',
      'X-Request-ID': DateTime.now().millisecondsSinceEpoch.toString(),
    };

    final response = await _client
        .post(url, headers: headers, body: jsonEncode(body))
        .timeout(_requestTimeout);

    // Handle rate limiting from server
    if (response.statusCode == 429) {
      throw APIException(type: APIErrorType.rateLimited, message: 'Rate limited');
    }

    // Check for successful status codes
    if (response.statusCode < 200 || response.statusCode >= 300) {
      try {
        final errorJson = jsonDecode(response.body) as Map<String, dynamic>;
        final errorMessage = errorJson['message'] as String? ?? 'Unknown error';
        throw APIException(type: APIErrorType.serverError, message: errorMessage);
      } catch (_) {
        throw APIException(
          type: APIErrorType.serverError,
          message: 'Status code: ${response.statusCode}',
        );
      }
    }

    // Decode response
    try {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return fromJson(data);
    } catch (e) {
      throw APIException(
        type: APIErrorType.decodingFailed,
        message: e.toString(),
        originalError: e,
      );
    }
  }

  // MARK: - Input Validation
  String _sanitizeString(String input) {
    var sanitized = input.trim();
    if (sanitized.length > 1000) {
      sanitized = sanitized.substring(0, 1000);
    }
    return sanitized;
  }

  void _validateIngredients(List<String> ingredients) {
    if (ingredients.length > 50) {
      throw APIException(
        type: APIErrorType.securityError,
        message: 'Too many ingredients specified (max 50).',
      );
    }
    for (final ingredient in ingredients) {
      if (ingredient.length > 100) {
        throw APIException(
          type: APIErrorType.securityError,
          message: 'Ingredient name too long (max 100 chars).',
        );
      }
    }
  }

  // MARK: - API Endpoints

  Future<List<Recipe>> generateRecipes({
    required List<String> ingredients,
    required String cuisine,
    required int servings,
    required bool isDietary,
    required bool isSweet,
    int? targetCalories,
    required String language,
  }) async {
    // Input Validation
    if (servings <= 0 || servings > 20) {
      throw APIException(
        type: APIErrorType.securityError,
        message: 'Invalid servings amount (1-20 allowed).',
      );
    }

    _validateIngredients(ingredients);

    final request = {
      'ingredients': ingredients.map(_sanitizeString).toList(),
      'cuisine': _sanitizeString(cuisine),
      'servings': servings,
      'isDietary': isDietary,
      'isSweet': isSweet,
      if (targetCalories != null) 'targetCalories': targetCalories,
      'language': _sanitizeString(language),
    };

    return _performRequest(
      endpoint: '/generateRecipes',
      body: request,
      fromJson: (data) {
        // Handle different response structures
        final recipesData = data['recipes'];
        if (recipesData is List) {
          return recipesData
              .cast<Map<String, dynamic>>()
              .map((r) => Recipe.fromJson(r))
              .toList();
        }
        return [];
      },
    );
  }

  Future<MealPlan> generateMealPlan({
    required List<String> ingredients,
    required int servings,
    required CalorieGoal target,
    required String cuisine,
    required String language,
    required bool isDietary,
  }) async {
    _validateIngredients(ingredients);

    final request = {
      'ingredients': ingredients.map(_sanitizeString).toList(),
      'servings': servings,
      'target': target.toJson(),
      'cuisine': _sanitizeString(cuisine),
      'language': _sanitizeString(language),
      'isDietary': isDietary,
    };

    return _performRequest(
      endpoint: '/generateMealPlan',
      body: request,
      fromJson: (data) => MealPlan.fromJson(data),
    );
  }
}
