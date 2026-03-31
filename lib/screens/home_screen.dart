import 'package:flutter/material.dart';
import '../components/components.dart';
import '../utils/localization.dart';
import '../models/models.dart';
import 'home_feed_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Screen _currentScreen = Screen.home;
  String _language = 'en';
  bool _showLanguageMenu = false;

  String translate(String key) => Localization.t(key, langCode: _language);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.grey.shade100],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // Header (only on home)
            if (_currentScreen == Screen.home)
              WebHeader(
                onHome: _goHome,
                language: _language,
                onLanguageChanged: (lang) {
                  setState(() {
                    _language = lang;
                    _showLanguageMenu = false;
                  });
                },
                showLanguageMenu: _showLanguageMenu,
                onToggleLanguageMenu: () {
                  setState(() => _showLanguageMenu = !_showLanguageMenu);
                },
                translate: translate,
              ),
            if (_showLanguageMenu && _currentScreen == Screen.home)
              LanguageMenu(
                onLanguageSelected: (lang) {
                  setState(() {
                    _language = lang;
                    _showLanguageMenu = false;
                  });
                },
                languages: Localization.supportedLanguages,
              ),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_currentScreen == Screen.home)
                      HomeFeedView(translate: translate),
                    if (_currentScreen == Screen.search)
                      _buildSearchContent(),
                    if (_currentScreen == Screen.mealPlan)
                      _buildMealPlanContent(),
                    if (_currentScreen == Screen.fit)
                      _buildFitnessContent(),
                    if (_currentScreen == Screen.profile)
                      _buildProfileContent(),
                  ],
                ),
              ),
            ),
            // Footer
            WebFooter(
              current: _currentScreen,
              onChanged: (screen) {
                setState(() => _currentScreen = screen);
              },
              savedRecipesCount: 0,
              savedPlansCount: 0,
              translate: translate,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchContent() {
    return const Padding(
      padding: EdgeInsets.only(top: 20),
      child: Center(
        child: Text('Search Content - Coming Soon'),
      ),
    );
  }

  Widget _buildMealPlanContent() {
    return const Padding(
      padding: EdgeInsets.only(top: 20),
      child: Center(
        child: Text('Meal Plan Content - Coming Soon'),
      ),
    );
  }

  Widget _buildFitnessContent() {
    return const Padding(
      padding: EdgeInsets.only(top: 20),
      child: Center(
        child: Text('Fitness Content - Coming Soon'),
      ),
    );
  }

  Widget _buildProfileContent() {
    return const Padding(
      padding: EdgeInsets.only(top: 20),
      child: Center(
        child: Text('Profile Content - Coming Soon'),
      ),
    );
  }

  void _goHome() {
    setState(() {
      _currentScreen = Screen.home;
    });
  }
}
