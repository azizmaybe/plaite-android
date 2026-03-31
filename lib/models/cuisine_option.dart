class CuisineOption {
  final String name;
  final String description;
  final String emoji;

  CuisineOption({
    required this.name,
    required this.description,
    required this.emoji,
  });

  static List<CuisineOption> get options => [
    CuisineOption(name: 'Tunisian', description: 'Rich, spicy, and full of flavor.', emoji: '🇹🇳'),
    CuisineOption(name: 'Moroccan', description: 'Aromatic spices and unique tagines.', emoji: '🇲🇦'),
    CuisineOption(name: 'Algerian', description: 'Hearty couscous and savory stews.', emoji: '🇩🇿'),
    CuisineOption(name: 'Libyan', description: 'Pasta, seafood, and bold tastes.', emoji: '🇱🇾'),
    CuisineOption(name: 'Egyptian', description: 'Ancient grains and flavorful street food.', emoji: '🇪🇬'),
    CuisineOption(name: 'Sudanese', description: 'Diverse flavors from across Africa.', emoji: '🇸🇩'),
    CuisineOption(name: 'World', description: 'International dishes from around the globe.', emoji: '🌍'),
  ];
}
