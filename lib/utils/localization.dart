class Localization {
  static const Map<String, Map<String, String>> _localizedStrings = {
    'en': {
      'app_name': 'Plaite',
      'search_title': 'Search',
      'fit_page_title': 'Fit',
      'profile_drawer_edit': 'Edit Profile',
      'profile_drawer_logout': 'Logout',
      'error_need_ingredients_desc': 'Please add at least one ingredient',
      'saved': 'Saved',
      'settings': 'Settings',
      'meal_plan': 'Meal Plan',
      'results': 'Results',
      'home': 'Home',
    },
    'fr': {
      'app_name': 'Plaite',
      'search_title': 'Recherche',
      'fit_page_title': 'Forme',
      'profile_drawer_edit': 'Modifier le profil',
      'profile_drawer_logout': 'Déconnexion',
      'error_need_ingredients_desc': 'Veuillez ajouter au moins un ingrédient',
      'saved': 'Enregistré',
      'settings': 'Paramètres',
      'meal_plan': 'Plan de repas',
      'results': 'Résultats',
      'home': 'Accueil',
    },
    'ar': {
      'app_name': 'Plaite',
      'search_title': 'بحث',
      'fit_page_title': 'لياقة',
      'profile_drawer_edit': 'تعديل الملف الشخصي',
      'profile_drawer_logout': 'تسجيل خروج',
      'error_need_ingredients_desc': 'الرجاء إضافة مكون واحد على الأقل',
      'saved': 'محفوظ',
      'settings': 'الإعدادات',
      'meal_plan': 'خطة الوجبات',
      'results': 'النتائج',
      'home': 'الرئيسية',
    },
    'de': {
      'app_name': 'Plaite',
      'search_title': 'Suche',
      'fit_page_title': 'Fitness',
      'profile_drawer_edit': 'Profil bearbeiten',
      'profile_drawer_logout': 'Abmelden',
      'error_need_ingredients_desc': 'Bitte fügen Sie mindestens eine Zutat hinzu',
      'saved': 'Gespeichert',
      'settings': 'Einstellungen',
      'meal_plan': 'Speiseplan',
      'results': 'Ergebnisse',
      'home': 'Startseite',
    },
  };

  static String t(String key, {String langCode = 'en'}) {
    return _localizedStrings[langCode]?[key] ?? _localizedStrings['en']?[key] ?? key;
  }

  static List<Map<String, String>> get supportedLanguages => [
    {'code': 'ar', 'name': 'العربية', 'asset': 'tnflag', 'country': 'Tunisia'},
    {'code': 'fr', 'name': 'Français', 'asset': 'frflag', 'country': 'France'},
    {'code': 'en', 'name': 'English', 'asset': 'ukflag', 'country': 'United Kingdom'},
    {'code': 'de', 'name': 'Deutsch', 'asset': 'deflag', 'country': 'Germany'},
  ];
}
