import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'backend_config.dart';

// Auth Response Models
class AuthUser {
  final String? id;
  final String? email;
  final String? fullName;
  final bool? emailConfirmed;

  AuthUser({this.id, this.email, this.fullName, this.emailConfirmed});

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'] as String?,
      email: json['email'] as String?,
      fullName: json['fullName'] as String?,
      emailConfirmed: json['emailConfirmed'] as bool?,
    );
  }
}

class UserProfileData {
  String? id;
  String? userId;
  String? email;
  String? fullName;
  String? username;
  String? avatarUrl;
  int? age;
  double? weight;
  double? height;
  String? gender;
  String? activityLevel;
  String? goal;
  int? dailyCalorieGoal;
  int? followersCount;
  int? followingCount;
  int? postsCount;
  int? reelsCount;
  String? createdAt;
  String? updatedAt;

  UserProfileData({
    this.id,
    this.userId,
    this.email,
    this.fullName,
    this.username,
    this.avatarUrl,
    this.age,
    this.weight,
    this.height,
    this.gender,
    this.activityLevel,
    this.goal,
    this.dailyCalorieGoal,
    this.followersCount,
    this.followingCount,
    this.postsCount,
    this.reelsCount,
    this.createdAt,
    this.updatedAt,
  });

  factory UserProfileData.fromJson(Map<String, dynamic> json) {
    return UserProfileData(
      id: json['id'] as String?,
      userId: json['user_id'] as String?,
      email: json['email'] as String?,
      fullName: json['full_name'] as String?,
      username: json['username'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      age: json['age'] as int?,
      weight: json['weight'] as double?,
      height: json['height'] as double?,
      gender: json['gender'] as String?,
      activityLevel: json['activity_level'] as String?,
      goal: json['goal'] as String?,
      dailyCalorieGoal: json['daily_calorie_goal'] as int?,
      followersCount: json['followers_count'] as int?,
      followingCount: json['following_count'] as int?,
      postsCount: json['posts_count'] as int?,
      reelsCount: json['reels_count'] as int?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'email': email,
      'full_name': fullName,
      'username': username,
      'avatar_url': avatarUrl,
      'age': age,
      'weight': weight,
      'height': height,
      'gender': gender,
      'activity_level': activityLevel,
      'goal': goal,
      'daily_calorie_goal': dailyCalorieGoal,
      'followers_count': followersCount,
      'following_count': followingCount,
      'posts_count': postsCount,
      'reels_count': reelsCount,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  bool get isProfileComplete {
    return age != null &&
        gender != null &&
        height != null &&
        weight != null &&
        activityLevel != null &&
        goal != null;
  }
}

class LoginResponse {
  final bool success;
  final String? accessToken;
  final String? refreshToken;
  final String? longLivedToken;
  final int? expiresIn;
  final int? expiresAt;
  final AuthUser? user;
  final UserProfileData? profile;
  final String? error;

  LoginResponse({
    required this.success,
    this.accessToken,
    this.refreshToken,
    this.longLivedToken,
    this.expiresIn,
    this.expiresAt,
    this.user,
    this.profile,
    this.error,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'] as bool? ?? false,
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      longLivedToken: json['longLivedToken'] as String?,
      expiresIn: json['expiresIn'] as int?,
      expiresAt: json['expiresAt'] as int?,
      user: json['user'] != null ? AuthUser.fromJson(json['user']) : null,
      profile: json['profile'] != null ? UserProfileData.fromJson(json['profile']) : null,
      error: json['error'] as String?,
    );
  }
}

class SignupResponse {
  final bool success;
  final String? message;
  final AuthUser? user;
  final String? error;

  SignupResponse({
    required this.success,
    this.message,
    this.user,
    this.error,
  });

  factory SignupResponse.fromJson(Map<String, dynamic> json) {
    return SignupResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      user: json['user'] != null ? AuthUser.fromJson(json['user']) : null,
      error: json['error'] as String?,
    );
  }
}

class ProfileResponse {
  final bool? success;
  final UserProfileData? profile;
  final String? error;

  ProfileResponse({this.success, this.profile, this.error});

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
      success: json['success'] as bool?,
      profile: json['profile'] != null ? UserProfileData.fromJson(json['profile']) : null,
      error: json['error'] as String?,
    );
  }
}

class MeResponse {
  final AuthUser? user;
  final UserProfileData? profile;
  final String? error;

  MeResponse({this.user, this.profile, this.error});

  factory MeResponse.fromJson(Map<String, dynamic> json) {
    return MeResponse(
      user: json['user'] != null ? AuthUser.fromJson(json['user']) : null,
      profile: json['profile'] != null ? UserProfileData.fromJson(json['profile']) : null,
      error: json['error'] as String?,
    );
  }
}

class GenericResponse {
  final bool success;
  final String? message;
  final String? error;

  GenericResponse({required this.success, this.message, this.error});

  factory GenericResponse.fromJson(Map<String, dynamic> json) {
    return GenericResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      error: json['error'] as String?,
    );
  }
}

// Auth Service Errors
enum AuthServiceErrorType {
  invalidURL,
  networkError,
  invalidResponse,
  authenticationFailed,
  tokenExpired,
  emailNotConfirmed,
  noSession,
  serverError,
  encodingError,
  decodingError,
  passwordTooWeak,
  invalidEmail,
  emailAlreadyExists,
  userNotFound,
  rateLimited,
}

class AuthException implements Exception {
  final AuthServiceErrorType type;
  final String message;

  AuthException({required this.type, required this.message});

  @override
  String toString() => message;
}

// Main Auth Service
class AuthService extends ChangeNotifier {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal() {
    _restoreSession();
  }

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  void notifyListeners() {
    // Ensure notifyListeners is called on main thread
    super.notifyListeners();
  }

  // Keychain keys
  static const String _accessTokenKey = 'plaite_access_token';
  static const String _refreshTokenKey = 'plaite_refresh_token';
  static const String _userIdKey = 'plaite_user_id';

  // Published state
  AuthUser? _currentUser;
  UserProfileData? _userProfile;
  bool _isAuthenticated = false;
  bool _isLoading = false;

  // Getters
  AuthUser? get currentUser => _currentUser;
  UserProfileData? get userProfile => _userProfile;
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  bool get isProfileComplete => _userProfile?.isProfileComplete ?? false;

  String? get accessToken => null; // Will load from storage when needed

  // MARK: - Session Management
  Future<void> _restoreSession() async {
    final accessToken = await _storage.read(key: _accessTokenKey);
    final refreshToken = await _storage.read(key: _refreshTokenKey);

    if (accessToken == null || refreshToken == null) {
      _isAuthenticated = false;
      notifyListeners();
      return;
    }

    try {
      final meResponse = await _getMe(accessToken: accessToken);
      if (meResponse.user != null) {
        _currentUser = meResponse.user;
        _userProfile = meResponse.profile;
        _isAuthenticated = true;
      }
    } catch (_) {
      // Token refresh will be attempted on next API call
    }
    notifyListeners();
  }

  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();

    try {
      final accessToken = await _storage.read(key: _accessTokenKey);
      if (accessToken != null) {
        await _makeRequest<GenericResponse>(
          endpoint: '/logout',
          method: 'POST',
          accessToken: accessToken,
          fromJson: (data) => GenericResponse.fromJson(data),
        );
      }
    } catch (_) {
      // Ignore logout errors, clear session anyway
    }

    await _clearSession();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _clearSession() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
    await _storage.delete(key: _userIdKey);
    _currentUser = null;
    _userProfile = null;
    _isAuthenticated = false;
  }

  // MARK: - Authentication Methods

  // OTP methods disabled for testing
  Future<Map<String, dynamic>> sendOTP({
    required String email,
    required String purpose,
    String fullName = '',
  }) async {
    return {'success': true, 'message': 'Email verification disabled in this build'};
  }

  Future<Map<String, dynamic>> verifyOTP({
    required String email,
    required String code,
    required String purpose,
  }) async {
    return {
      'success': true,
      'valid': true,
      'message': 'Email verification disabled in this build',
      'verificationToken': 'disabled-token',
    };
  }

  Future<SignupResponse> signUp({
    required String email,
    required String password,
    required String fullName,
    String? verificationToken,
  }) async {
    _isLoading = true;
    notifyListeners();

    if (!_isValidEmail(email)) {
      _isLoading = false;
      notifyListeners();
      throw AuthException(type: AuthServiceErrorType.invalidEmail, message: 'Invalid email');
    }

    if (!_isValidPassword(password)) {
      _isLoading = false;
      notifyListeners();
      throw AuthException(type: AuthServiceErrorType.passwordTooWeak, message: 'Password too weak');
    }

    final body = {
      'email': email.toLowerCase().trim(),
      'password': password,
      'fullName': fullName.trim(),
      if (verificationToken != null) 'verificationToken': verificationToken,
    };

    try {
      final response = await _makeRequest<SignupResponse>(
        endpoint: '/signup',
        method: 'POST',
        body: body,
        fromJson: (data) => SignupResponse.fromJson(data),
      );

      if (!response.success && response.error != null) {
        if (response.error!.toLowerCase().contains('already exists')) {
          throw AuthException(
            type: AuthServiceErrorType.emailAlreadyExists,
            message: 'Email already exists',
          );
        }
        throw AuthException(
          type: AuthServiceErrorType.authenticationFailed,
          message: response.error!,
        );
      }

      // Auto sign in after successful signup
      if (response.success) {
        try {
          await signIn(email: email, password: password, remember: true);
        } catch (_) {
          // Don't fail signup if auto-signin fails
        }
      }

      return response;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<LoginResponse> signIn({
    required String email,
    required String password,
    bool remember = true,
  }) async {
    _isLoading = true;
    notifyListeners();

    final body = {
      'email': email.toLowerCase().trim(),
      'password': password,
      'remember': remember,
    };

    try {
      final response = await _makeRequest<LoginResponse>(
        endpoint: '/login',
        method: 'POST',
        body: body,
        fromJson: (data) => LoginResponse.fromJson(data),
      );

      if (!response.success && response.error != null) {
        if (response.error!.toLowerCase().contains('invalid')) {
          throw AuthException(
            type: AuthServiceErrorType.authenticationFailed,
            message: 'Invalid email or password',
          );
        }
        throw AuthException(
          type: AuthServiceErrorType.authenticationFailed,
          message: response.error!,
        );
      }

      // Save tokens
      if (response.accessToken != null) {
        await _storage.write(key: _accessTokenKey, value: response.accessToken);
      }
      if (response.longLivedToken != null) {
        await _storage.write(key: _refreshTokenKey, value: response.longLivedToken);
      } else if (response.refreshToken != null) {
        await _storage.write(key: _refreshTokenKey, value: response.refreshToken);
      }
      if (response.user?.id != null) {
        await _storage.write(key: _userIdKey, value: response.user!.id!);
      }

      _currentUser = response.user;
      _userProfile = response.profile;
      _isAuthenticated = true;

      return response;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<ProfileResponse> updateProfile({
    String? fullName,
    int? age,
    String? gender,
    double? height,
    double? weight,
    String? activityLevel,
    String? goal,
    int? dailyCalorieGoal,
    String? avatarUrl,
  }) async {
    _isLoading = true;
    notifyListeners();

    final accessToken = await _storage.read(key: _accessTokenKey);
    if (accessToken == null) {
      _isLoading = false;
      notifyListeners();
      throw AuthException(type: AuthServiceErrorType.noSession, message: 'No active session');
    }

    final body = <String, dynamic>{};
    if (fullName != null) body['fullName'] = fullName;
    if (age != null) body['age'] = age;
    if (gender != null) body['gender'] = gender;
    if (height != null) body['height'] = height;
    if (weight != null) body['weight'] = weight;
    if (activityLevel != null) body['activityLevel'] = activityLevel;
    if (goal != null) body['goal'] = goal;
    if (dailyCalorieGoal != null) body['dailyCalorieGoal'] = dailyCalorieGoal;
    if (avatarUrl != null) body['avatarUrl'] = avatarUrl;

    try {
      final response = await _makeRequest<ProfileResponse>(
        endpoint: '/profile',
        method: 'POST',
        body: body,
        accessToken: accessToken,
        fromJson: (data) => ProfileResponse.fromJson(data),
      );

      if (response.profile != null) {
        _userProfile = response.profile;
        notifyListeners();
      }

      return response;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<MeResponse> _getMe({required String accessToken}) async {
    return _makeRequest<MeResponse>(
      endpoint: '/me',
      method: 'GET',
      accessToken: accessToken,
      fromJson: (data) => MeResponse.fromJson(data),
    );
  }

  // MARK: - Helpers

  Future<T> _makeRequest<T>({
    required String endpoint,
    required String method,
    Map<String, dynamic>? body,
    String? accessToken,
    required T Function(Map<String, dynamic>) fromJson,
  }) async {
    final url = Uri.parse('${BackendConfig.authBaseURL}${BackendConfig.authPath}$endpoint');

    final headers = {
      'Content-Type': 'application/json',
    };
    if (accessToken != null) {
      headers['Authorization'] = 'Bearer $accessToken';
    }

    final request = http.Request(method, url)
      ..headers.addAll(headers)
      ..body = body != null ? jsonEncode(body) : '';

    final streamedResponse = await request.send();
    final responseString = await streamedResponse.stream.bytesToString();

    if (streamedResponse.statusCode < 200 || streamedResponse.statusCode >= 300) {
      final data = jsonDecode(responseString) as Map<String, dynamic>?;
      final error = data?['error'] as String? ?? 'Unknown error';
      throw AuthException(type: AuthServiceErrorType.serverError, message: error);
    }

    final data = jsonDecode(responseString) as Map<String, dynamic>;
    return fromJson(data);
  }

  bool _isValidEmail(String email) {
    final pattern = RegExp(r'^[^\s@]+@[^\s@]+$');
    return pattern.hasMatch(email);
  }

  bool _isValidPassword(String password) {
    if (password.length < 8) return false;
    if (!password.contains(RegExp(r'[A-Z]'))) return false;
    if (!password.contains(RegExp(r'[a-z]'))) return false;
    if (!password.contains(RegExp(r'[0-9]'))) return false;
    return true;
  }
}
