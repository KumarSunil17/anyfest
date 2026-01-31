import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:anyfest/core/theme.dart';
import 'package:anyfest/features/meal_planner/pages/weekly_meal_planner_page.dart';
import 'package:go_router/go_router.dart';

class AIKitchenAssistantSheet extends StatelessWidget {
  const AIKitchenAssistantSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "AI Kitchen Assistant",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            "How can I help you in the kitchen today?",
            style: TextStyle(color: AppTheme.textSecondaryColor),
          ),
          const SizedBox(height: 32),
          _buildAssistOption(
            icon: LucideIcons.camera,
            title: "AI Food Scanner",
            subtitle: "Identify ingredients & get nutrition info",
            color: Colors.blue,
            onTap: () {},
          ),
          const SizedBox(height: 16),
          _buildAssistOption(
            icon: LucideIcons.calendarDays,
            title: "Weekly Meal Planner",
            subtitle: "Organize your nutrition and habit streak",
            color: AppTheme.primaryColor,
            onTap: () {
              context.pop(); // Close sheet
              context.push(WeeklyMealPlannerPage.routeName);
            },
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildAssistOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: color.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            Icon(LucideIcons.chevronRight, color: color),
          ],
        ),
      ),
    );
  }
}
