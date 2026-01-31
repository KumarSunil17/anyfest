import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:anyfest/features/meal_planner/controller/wizard_controller.dart';
import 'package:anyfest/features/meal_planner/widgets/wizard_widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:anyfest/core/theme.dart';

class Step9Allergies extends GetView<MealPlannerWizardController> {
  const Step9Allergies({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Any allergies or dislikes?",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          Text(
            "Helps us to avoid any harmful ingredients.",
            style: const TextStyle(color: AppTheme.textSecondaryColor),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView(
              children: [
                _buildSectionTitle(
                  "Critical Allergies",
                  LucideIcons.alertTriangle,
                  Colors.red,
                ),
                const SizedBox(height: 12),
                _buildTagGroup([
                  'Peanuts',
                  'Tree Nuts',
                  'Milk',
                  'Eggs',
                  'Soy',
                  'Wheat',
                  'Fish',
                  'Shellfish',
                  "Crab",
                  "Shrimp",
                  "Lobster",
                  "Mustard",
                  "Sesame",
                ], controller.allergies),
                const SizedBox(height: 24),
                _buildSectionTitle(
                  "Food Dislikes",
                  LucideIcons.thumbsDown,
                  Colors.orange,
                ),
                const SizedBox(height: 12),
                _buildTagGroup([
                  'Mushrooms',
                  'Olives',
                  'Onions',
                  'Garlic',
                  'Bell Peppers',
                  'Spinach',
                  'Cilantro',
                  'Eggplant',
                ], controller.dislikes),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildTagGroup(List<String> options, RxList<String> selectedList) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options
          .map(
            (tag) => Obx(() {
              return SelectionChip(
                value: tag,
                isSelected: selectedList.contains(tag),
                onChanged: (val) {
                  if (selectedList.contains(val))
                    selectedList.remove(tag);
                  else
                    selectedList.add(tag);
                },
              );
            }),
          )
          .toList(),
    );
  }
}

class Step10PreferencesBudget extends GetView<MealPlannerWizardController> {
  const Step10PreferencesBudget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Preferences & Budget",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            "Helps us to personalize your diet plans",
            style: const TextStyle(color: AppTheme.textSecondaryColor),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: [
                _buildLabel("Cuisines"),
                _buildTagGroup([
                  'Indian',
                  'Chinese',
                  'Italian',
                  'Mexican',
                  'Japanese',
                  'Mediterranean',
                ], controller.selectedCuisines),

                const SizedBox(height: 24),
                _buildLabel("Health Goals"),
                _buildTagGroup([
                  'Muscle Gain',
                  'Heart Health',
                  'Better Digestion',
                  'More Energy',
                ], controller.selectedHealthGoals),

                const SizedBox(height: 24),
                _buildLabel("Cooking Time"),
                _buildSingleSelect([
                  '15-30 mins easy',
                  '45-60 mins moderate',
                  'No time limit',
                ], controller.cookingTime),

                const SizedBox(height: 24),
                _buildLabel("Kitchen Setup"),
                _buildSingleSelect([
                  'Air Fryer',
                  'Rice Cooker',
                  'Full Kitchen',
                ], controller.kitchenSetup),

                const SizedBox(height: 24),
                _buildLabel("How often you want to cook"),
                _buildSingleSelect([
                  'Daily 3 meals',
                  'Daily 2 meals',
                  '5 times a week',
                  '3 times a week',
                  'Weekend only',
                  'Once a week',
                ], controller.cookingFrequency),

                const SizedBox(height: 24),
                _buildLabel("Preferred food per day"),
                _buildWeekdaySelector(),

                const SizedBox(height: 24),
                _buildLabel("Weekly Budget"),
                Obx(
                  () => Column(
                    children: [
                      Text(
                        "₹${controller.weeklyBudget.value.round()}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      RangeSlider(
                        values: RangeValues(0, controller.weeklyBudget.value),
                        min: 0,
                        max: 10000,
                        divisions: 20,
                        onChanged: (val) =>
                            controller.weeklyBudget.value = val.end,
                        activeColor: AppTheme.primaryColor,
                      ),
                    ],
                  ),
                ),
                const TipComponent(
                  tip:
                      "Smart budgeting: We'll optimize your meal plan to fit your wallet without compromising nutrition.",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekdaySelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: controller.weekdayDietPreference.keys
            .map(
              (day) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Column(
                  children: [
                    Text(
                      day,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Obx(() {
                      final current = controller.weekdayDietPreference[day];
                      return GestureDetector(
                        onTap: () {
                          controller.weekdayDietPreference[day] =
                              current == 'Non-Veg' ? 'Veg' : 'Non-Veg';
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: current == 'Veg'
                                ? Colors.green
                                : AppTheme.primaryColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            current!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildLabel(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(
      label,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
  );

  Widget _buildTagGroup(List<String> options, RxList<String> selectedList) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options
          .map(
            (tag) => Obx(() {
              return SelectionChip(
                value: tag,
                isSelected: selectedList.contains(tag),
                onChanged: (val) {
                  if (selectedList.contains(val))
                    selectedList.remove(tag);
                  else
                    selectedList.add(tag);
                },
              );
            }),
          )
          .toList(),
    );
  }

  Widget _buildSingleSelect(List<String> options, RxString selectedValue) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options
          .map(
            (item) => Obx(() {
              final isSelected = selectedValue.value == item;
              return SelectionChip(
                value: item,
                isSelected: isSelected,
                onChanged: (val) {
                  selectedValue.value = item ?? "";
                },
              );
            }),
          )
          .toList(),
    );
  }
}

class Step11CookingSkill extends GetView<MealPlannerWizardController> {
  const Step11CookingSkill({super.key});

  @override
  Widget build(BuildContext context) {
    final levels = [
      {
        'title': "No experience",
        'sub': "Can boil water",
        'icon': LucideIcons.flame,
      },
      {
        'title': "Can make noodles",
        'sub': "Pasta, stir-fry basics",
        'icon': LucideIcons.utensils,
      },
      {
        'title': "Can make simple dishes",
        'sub': "Multi-course meals",
        'icon': LucideIcons.chefHat,
      },
      {
        'title': "Can make complex dishes",
        'sub': "I am the kitchen king",
        'icon': LucideIcons.crown,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Cooking level",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        ...levels.map(
          (l) => Obx(
            () => SelectionCard(
              title: l['title'] as String,
              subtitle: l['sub'] as String,
              icon: l['icon'] as IconData,
              isSelected: controller.cookingSkill.value == l['title'],
              onTap: () => controller.cookingSkill.value = l['title'] as String,
            ),
          ),
        ),
      ],
    );
  }
}
