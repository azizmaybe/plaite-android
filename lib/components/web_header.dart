import 'package:flutter/material.dart';

class WebHeader extends StatelessWidget {
  final VoidCallback onHome;
  final String language;
  final Function(String) onLanguageChanged;
  final bool showLanguageMenu;
  final VoidCallback onToggleLanguageMenu;
  final String Function(String) translate;

  const WebHeader({
    super.key,
    required this.onHome,
    required this.language,
    required this.onLanguageChanged,
    required this.showLanguageMenu,
    required this.onToggleLanguageMenu,
    required this.translate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Logo
            GestureDetector(
              onTap: onHome,
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/app_logo.png',
                    width: 40,
                    height: 40,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.restaurant_rounded,
                        size: 40,
                        color: Colors.orange.shade700,
                      );
                    },
                  ),
                  const SizedBox(width: 12),
                  Text(
                    translate('app_name'),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            // Language Picker
            GestureDetector(
              onTap: onToggleLanguageMenu,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _getFlagIcon(language),
                    const SizedBox(width: 8),
                    Text(
                      language.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      showLanguageMenu ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getFlagIcon(String languageCode) {
    final Map<String, String> flagAssets = {
      'en': 'assets/images/ukflag.png',
      'fr': 'assets/images/frflag.png',
      'ar': 'assets/images/tnflag.png',
      'de': 'assets/images/deflag.png',
    };

    final assetPath = flagAssets[languageCode];
    if (assetPath != null) {
      return Image.asset(
        assetPath,
        width: 24,
        height: 18,
        errorBuilder: (context, error, stackTrace) {
          return _getFlagEmoji(languageCode);
        },
      );
    }
    return _getFlagEmoji(languageCode);
  }

  Widget _getFlagEmoji(String languageCode) {
    final Map<String, String> emojiFlags = {
      'en': '🇬🇧',
      'fr': '🇫🇷',
      'ar': '🇹🇳',
      'de': '🇩🇪',
    };
    return Text(emojiFlags[languageCode] ?? '🌍');
  }
}

class LanguageMenu extends StatelessWidget {
  final Function(String) onLanguageSelected;
  final List<Map<String, String>> languages;

  const LanguageMenu({
    super.key,
    required this.onLanguageSelected,
    required this.languages,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: languages.map((lang) {
          return ListTile(
            leading: Text(lang['code'] == 'en' ? '🇬🇧' :
                         lang['code'] == 'fr' ? '🇫🇷' :
                         lang['code'] == 'ar' ? '🇹🇳' : '🇩🇪'),
            title: Text(lang['name']!),
            onTap: () => onLanguageSelected(lang['code']!),
          );
        }).toList(),
      ),
    );
  }
}
