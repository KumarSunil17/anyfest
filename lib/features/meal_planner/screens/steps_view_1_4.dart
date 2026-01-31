import 'package:anyfest/core/input_decorations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:anyfest/features/meal_planner/controller/wizard_controller.dart';
import 'package:anyfest/features/meal_planner/widgets/wizard_widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:anyfest/core/theme.dart';
import 'package:intl/intl.dart';

class Step1Gender extends GetView<MealPlannerWizardController> {
  const Step1Gender({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  "What is your gender?",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Text(
                  "This helps calculate your nutritional needs",
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 24),
                Obx(
                  () => SelectionCard(
                    title: "Male",
                    icon: Icons.male,
                    isSelected: controller.gender.value == 'Male',
                    onTap: () => controller.gender.value = 'Male',
                  ),
                ),
                Obx(
                  () => SelectionCard(
                    title: "Female",
                    icon: Icons.female,
                    isSelected: controller.gender.value == 'Female',
                    onTap: () => controller.gender.value = 'Female',
                  ),
                ),
                Obx(
                  () => SelectionCard(
                    title: "Other",
                    icon: Icons.transgender,
                    isSelected: controller.gender.value == 'Other',
                    onTap: () => controller.gender.value = 'Other',
                  ),
                ),
              ],
            ),
          ),
        ),
        const TipComponent(
          tip:
              "Men typically need 400-500 more calories to maintain their weight compared to women.",
        ),
      ],
    );
  }
}

class Step2Age extends GetView<MealPlannerWizardController> {
  const Step2Age({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "When were you born?",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            "Age helps calculate your nutritional needs",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: CalendarDatePicker(
              initialDate: DateTime(2000),
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
              onDateChanged: (date) {
                controller.dob.value = date;
              },
            ),
          ),
          Obx(
            () => controller.dob.value != null
                ? TipComponent(
                    tip:
                        "At ${controller.age} years age, your metabolic rate is ${controller.age < 30 ? 'peaking' : 'stabilizing'}.",
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class Step3Measurements extends GetView<MealPlannerWizardController> {
  const Step3Measurements({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Measurements",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            "This helps calculate your calorie and nutrition targets.",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          Obx(
            () => _buildInput(
              label: "Height",
              value: controller.height.value.toString(),
              currentUnit: controller.heightUnit.value,
              units: const ["cm", "ft"],
              onChanged: (val) =>
                  controller.height.value = double.tryParse(val) ?? 0,
              onUnitChanged: (val) => controller.heightUnit.value = val!,
            ),
          ),
          const SizedBox(height: 20),
          Obx(
            () => _buildInput(
              label: "Weight",
              value: controller.weight.value.toString(),
              currentUnit: controller.weightUnit.value,
              units: const ["kg", "lbs"],
              onChanged: (val) =>
                  controller.weight.value = double.tryParse(val) ?? 0,
              onUnitChanged: (val) => controller.weightUnit.value = val!,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInput({
    required String label,
    required String value,
    required String currentUnit,
    required List<String> units,
    required Function(String) onChanged,
    required Function(String?) onUnitChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            CupertinoSlidingSegmentedControl<String>(
              groupValue: currentUnit,
              children: {
                for (var unit in units)
                  unit: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(unit, style: const TextStyle(fontSize: 12)),
                  ),
              },
              onValueChanged: onUnitChanged,
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: value,
          keyboardType: TextInputType.number,
          onChanged: onChanged,
          decoration: AppDecorations.inputDecoration(
            hint: "Enter ${label.toLowerCase()}",
          ).copyWith(suffixText: currentUnit),
        ),
      ],
    );
  }
}

class Step4Goal extends GetView<MealPlannerWizardController> {
  const Step4Goal({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "What is your primary goal?",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            "This determines your calorie and nutrition targets.",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          Obx(
            () => SelectionCard(
              title: "Lose Weight",
              subtitle: "Burn fat and get leaner",
              icon: LucideIcons.trendingDown,
              isSelected: controller.primaryGoal.value == 'Lose Weight',
              onTap: () => controller.primaryGoal.value = 'Lose Weight',
            ),
          ),
          Obx(
            () => SelectionCard(
              title: "Maintain Weight",
              subtitle: "Keep your current physique",
              icon: LucideIcons.activity,
              isSelected: controller.primaryGoal.value == 'Maintain Weight',
              onTap: () => controller.primaryGoal.value = 'Maintain Weight',
            ),
          ),
          Obx(
            () => SelectionCard(
              title: "Gain Weight",
              subtitle: "Build muscle and strength",
              icon: LucideIcons.trendingUp,
              isSelected: controller.primaryGoal.value == 'Gain Weight',
              onTap: () => controller.primaryGoal.value = 'Gain Weight',
            ),
          ),
        ],
      ),
    );
  }
}
