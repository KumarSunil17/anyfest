import 'package:anyfest/core/input_decorations.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:anyfest/features/meal_planner/controller/wizard_controller.dart';
import 'package:anyfest/features/meal_planner/widgets/wizard_widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:anyfest/core/theme.dart';

class Step5TargetWeight extends GetView<MealPlannerWizardController> {
  const Step5TargetWeight({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "What is your target weight?",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Obx(
            () => Text(
              "Your current weight is ${controller.weight.value} ${controller.weightUnit.value}",
              style: const TextStyle(color: AppTheme.textSecondaryColor),
            ),
          ),
          const SizedBox(height: 24),
          TextFormField(
            initialValue: controller.targetWeight.value.toString(),
            keyboardType: TextInputType.number,
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
            textAlign: TextAlign.center,
            decoration: AppDecorations.inputDecoration().copyWith(
              labelText: "Enter target weight",
              border: InputBorder.none,
              suffixText: controller.weightUnit.value,
              hintStyle: TextStyle(fontSize: 14),
            ),
            onChanged: (val) =>
                controller.targetWeight.value = double.tryParse(val) ?? 0,
          ),
        ],
      ),
    );
  }
}

class Step6Pace extends GetView<MealPlannerWizardController> {
  const Step6Pace({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "How fast do you want to reach your target?",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Obx(
            () => SelectionCard(
              title: "Slow",
              subtitle: "0.25 kg/week - Sustainable & Gentle",
              isSelected: controller.weightLossPace.value == 'Slow',
              onTap: () => controller.weightLossPace.value = 'Slow',
            ),
          ),
          Obx(
            () => SelectionCard(
              title: "Medium",
              subtitle: "0.5 kg/week - Recommended Balance",
              isSelected: controller.weightLossPace.value == 'Medium',
              onTap: () => controller.weightLossPace.value = 'Medium',
              isRecommended: true,
            ),
          ),
          Obx(
            () => SelectionCard(
              title: "Fast",
              subtitle: "1 kg/week - Intensive Effort",
              isSelected: controller.weightLossPace.value == 'Fast',
              onTap: () => controller.weightLossPace.value = 'Fast',
            ),
          ),
        ],
      ),
    );
  }
}

class Step7Activity extends GetView<MealPlannerWizardController> {
  const Step7Activity({super.key});

  @override
  Widget build(BuildContext context) {
    final levels = [
      {'title': 'Sedentary', 'sub': 'Little to no exercise'},
      {'title': 'Lightly active', 'sub': '1-3 days/week'},
      {'title': 'Moderately active', 'sub': '3-5 days/week'},
      {'title': 'Very active', 'sub': '6-7 days/week'},
      {'title': 'Extra active', 'sub': 'Professional Athlete/Intensive job'},
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "How active are you?",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            "This affects your calorie needs.",
            style: const TextStyle(color: AppTheme.textSecondaryColor),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: levels
                  .map(
                    (l) => Obx(
                      () => SelectionCard(
                        title: l['title']!,
                        subtitle: l['sub'],
                        isSelected:
                            controller.activityLevel.value == l['title'],
                        onTap: () =>
                            controller.activityLevel.value = l['title']!,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 8),
          const TipComponent(
            tip: "Regular exercise can boost your metabolism by 15-20%.",
          ),
        ],
      ),
    );
  }
}

class Step8Diet extends GetView<MealPlannerWizardController> {
  const Step8Diet({super.key});

  @override
  Widget build(BuildContext context) {
    final diets = [
      "Vegetarian",
      "Non-vegetarian",
      "Vegan",
      "Keto",
      "Paleo",
      "Pescatarian",
      "Low Carb",
      "Mediterranean",
      "DASH Diet",
      "Whole30",
      "Flexitarian",
      "Intermittent Fasting",
      "Halal",
      "Gluten-Free",
      "Dairy-Free",
      "Carnivore",
      "Atkins",
      "Raw Food",
      "Low FODMAP",
      "Plant-Based",
      "High Protein",
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "What is your diet plan?",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            "Select the diet that matches your preferences.",
            style: const TextStyle(color: AppTheme.textSecondaryColor),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: diets
                .map(
                  (diet) => Obx(
                    () => SelectionChip(
                      value: diet,
                      isSelected: controller.dietType.value == diet,
                      onChanged: (val) => controller.dietType.value = val,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
