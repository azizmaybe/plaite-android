class BackendConfig {
  // Auth Service
  static const String authBaseURL = 'https://auth-dusky-five.vercel.app';

  // Posts Service
  static const String postsBaseURL = 'https://posts-ashen-two.vercel.app';

  // Reels Service
  static const String reelsBaseURL = 'https://reels-roan.vercel.app';

  // Recipes Service
  static const String recipesBaseURL = 'https://recipes-teal-seven.vercel.app';

  // Saved Recipes Service
  static const String savedRecipesBaseURL = 'https://tunidish-saved-recipe.vercel.app';

  // Social Service
  static const String socialBaseURL = 'https://social-nine-iota.vercel.app';

  // Nutrition Service
  static const String nutritionBaseURL = 'https://nutrition-six-nu.vercel.app';

  // Coach Service
  static const String coachBaseURL = 'https://tunidish-ai-coach.vercel.app';

  // Fitness Service
  static const String fitnessBaseURL = 'https://tunidish-fitness.vercel.app';

  // Legacy baseURL for backward compatibility
  static const String baseURL = authBaseURL;

  static const String authPath = '/api/auth';

  // Temporary testing flag
  static const bool skipEmailVerification = true;
}
