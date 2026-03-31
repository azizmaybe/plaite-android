import 'package:flutter/material.dart';
import '../models/navigation.dart';

class WebFooter extends StatelessWidget {
  final Screen current;
  final Function(Screen) onChanged;
  final int savedRecipesCount;
  final int savedPlansCount;
  final String Function(String) translate;

  const WebFooter({
    super.key,
    required this.current,
    required this.onChanged,
    required this.savedRecipesCount,
    required this.savedPlansCount,
    required this.translate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 18,
        right: 18,
        bottom: MediaQuery.of(context).padding.bottom + 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              icon: Icons.home_outlined,
              activeIcon: Icons.home,
              label: translate('home'),
              isActive: current == Screen.home,
              onTap: () => onChanged(Screen.home),
            ),
            _buildNavItem(
              icon: Icons.search_outlined,
              activeIcon: Icons.search,
              label: translate('search_title'),
              isActive: current == Screen.search,
              onTap: () => onChanged(Screen.search),
            ),
            _buildNavItem(
              icon: Icons.calendar_today_outlined,
              activeIcon: Icons.calendar_today,
              label: translate('meal_plan'),
              isActive: current == Screen.mealPlan,
              onTap: () => onChanged(Screen.mealPlan),
            ),
            _buildNavItem(
              icon: Icons.bookmark_border_outlined,
              activeIcon: Icons.bookmark,
              label: translate('saved'),
              isActive: current == Screen.savedRecipes || current == Screen.savedPlans,
              badgeCount: savedRecipesCount + savedPlansCount,
              onTap: () => onChanged(Screen.savedRecipes),
            ),
            _buildNavItem(
              icon: Icons.fitness_center_outlined,
              activeIcon: Icons.fitness_center,
              label: translate('fit_page_title'),
              isActive: current == Screen.fit,
              onTap: () => onChanged(Screen.fit),
            ),
            _buildNavItem(
              icon: Icons.person_outline,
              activeIcon: Icons.person,
              label: 'Profile',
              isActive: current == Screen.profile,
              onTap: () => onChanged(Screen.profile),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
    int? badgeCount,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                isActive ? activeIcon : icon,
                color: isActive ? Colors.purple : Colors.grey,
                size: 24,
              ),
              if (badgeCount != null && badgeCount > 0)
                Positioned(
                  right: -8,
                  top: -8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      badgeCount > 99 ? '99+' : '$badgeCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isActive ? Colors.purple : Colors.grey,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
