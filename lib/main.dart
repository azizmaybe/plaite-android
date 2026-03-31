import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'services/services.dart';
import 'viewmodels/viewmodels.dart';
import 'screens/screens.dart';
import 'screens/auth_container.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PlaiteApp());
}

class PlaiteApp extends StatefulWidget {
  const PlaiteApp({super.key});

  @override
  State<PlaiteApp> createState() => _PlaiteAppState();
}

class _PlaiteAppState extends State<PlaiteApp> {
  bool _isSplashComplete = false;
  bool _hasSeenOnboarding = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  Future<void> _checkOnboardingStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _hasSeenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => RecipeViewModel()),
        ChangeNotifierProvider(create: (_) => MealPlanViewModel()),
        ChangeNotifierProvider(create: (_) => StorageService()),
      ],
      child: MaterialApp(
        title: 'Plaite',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.purple,
            brightness: Brightness.light,
          ),
          fontFamily: 'Roboto',
          cardTheme: CardThemeData(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        home: _buildHome(),
      ),
    );
  }

  Widget _buildHome() {
    if (!_isLoading && !_isSplashComplete) {
      return SplashScreen(
        onComplete: (complete) {
          setState(() => _isSplashComplete = complete);
        },
      );
    }

    if (!_isLoading && !_hasSeenOnboarding) {
      return OnboardingScreen(
        onComplete: (complete) {
          setState(() => _hasSeenOnboarding = complete);
        },
      );
    }

    // Check authentication status
    return Consumer<AuthService>(
      builder: (context, authService, child) {
        if (!authService.isAuthenticated) {
          return AuthContainerView(
            onAuthenticated: () {
              // Auth state will update via ChangeNotifier
            },
          );
        }

        return const HomeScreen();
      },
    );
  }
}
