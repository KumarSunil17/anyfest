import 'package:anyfest/features/home/widgets/weekly_streak_plan_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:anyfest/core/theme.dart';
import 'package:anyfest/features/meal_planner/controller/wizard_controller.dart';
import 'package:anyfest/features/meal_planner/pages/meal_planner_wizard_page.dart';
import 'package:go_router/go_router.dart';

class WeeklyMealPlannerPage extends StatelessWidget {
  static const String routeName = '/weekly-meal-planner';

  const WeeklyMealPlannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MealPlannerWizardController());

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text(
          "Weekly Meal Planner",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WeeklyStreakPlanTile(),
            const SizedBox(height: 28),
            Center(
              child: OutlinedButton.icon(
                onPressed: () {
                  context.push(MealPlannerWizardPage.routeName);
                },
                icon: Icon(LucideIcons.settings),
                label: Text("Update your health profile"),
                style: OutlinedButton.styleFrom(
                  textStyle: TextStyle(fontWeight: FontWeight.w600),
                  side: BorderSide(color: AppTheme.primaryColor),
                ),
              ),
            ),

            const SizedBox(height: 16),
            const Text(
              "Your Overview",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Obx(() {
              final stats = controller.results;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.2,
                children: [
                  _buildStatCard(
                    "Today's Progress",
                    "75%",
                    LucideIcons.checkCircle,
                    Colors.green,
                  ),
                  _buildStatCard(
                    "Daily Target",
                    "${stats['daily_goal'] ?? 0} kcal",
                    LucideIcons.target,
                    Colors.orange,
                  ),
                  _buildStatCard(
                    "Protein",
                    "${stats['protein'] ?? 0}g",
                    LucideIcons.zap,
                    Colors.blue,
                  ),
                  _buildStatCard(
                    "Goal",
                    controller.primaryGoal.value.isEmpty
                        ? "Not set"
                        : controller.primaryGoal.value,
                    LucideIcons.trendingUp,
                    Colors.purple,
                  ),
                  _buildStatCard(
                    "BMI",
                    stats['bmi'] ?? "0.0",
                    LucideIcons.scale,
                    Colors.red,
                  ),
                  _buildStatCard(
                    "Health Status",
                    stats['bmi_status'] ?? "Unknown",
                    LucideIcons.heart,
                    Colors.pink,
                  ),
                ],
              );
            }),
            const SizedBox(height: 32),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
