import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:anyfest/features/meal_planner/controller/wizard_controller.dart';
import 'package:anyfest/features/meal_planner/widgets/wizard_widgets.dart';
import 'package:anyfest/features/meal_planner/screens/steps_view_1_4.dart';
import 'package:anyfest/features/meal_planner/screens/steps_view_5_8.dart';
import 'package:anyfest/features/meal_planner/screens/steps_view_9_11.dart';
import 'package:anyfest/features/meal_planner/screens/steps_view_12.dart';
import 'package:anyfest/core/theme.dart';

class MealPlannerWizardPage extends StatefulWidget {
  static const String routeName = '/meal-planner-wizard';

  const MealPlannerWizardPage({super.key});

  @override
  State<MealPlannerWizardPage> createState() => _MealPlannerWizardPageState();
}

class _MealPlannerWizardPageState extends State<MealPlannerWizardPage> {
  final controller = Get.put(MealPlannerWizardController());
  @override
  void dispose() {
    super.dispose();
    Get.delete<MealPlannerWizardController>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        leading: CloseButton(
          color: Colors.white,
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: AppTheme.primaryGradient),
        ),
        titleSpacing: 40,
        title: Obx(
          () => LinearProgressIndicator(
            value: controller.currentStep.value / controller.totalSteps,
            backgroundColor: Colors.white60,
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            minHeight: 8,
          ),
        ),
        actions: [
          Column(
            crossAxisAlignment: .end,
            children: [
              Text(
                "Step",
                style: const TextStyle(fontSize: 12, color: Colors.white),
              ),
              Obx(
                () => Text(
                  "${controller.currentStep.value}/${controller.totalSteps}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 16),
        ],
      ),
      body: PageView(
        controller: controller.pageController,
        physics: const NeverScrollableScrollPhysics(), // Disable swipe
        children: const [
          Step1Gender(),
          Step2Age(),
          Step3Measurements(),
          Step4Goal(),
          Step5TargetWeight(),
          Step6Pace(),
          Step7Activity(),
          Step8Diet(),
          Step9Allergies(),
          Step10PreferencesBudget(),
          Step11CookingSkill(),
          Step12Results(),
        ],
      ),
      bottomNavigationBar: Obx(() {
        if (controller.currentStep.value == controller.totalSteps &&
            !controller.isCalculating.value) {
          return WizardBottomBar(
            onNext: () {
              context.pop();
              Get.snackbar(
                "Setup Complete",
                "Your meal plan is ready!",
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            nextLabel: "Complete Setup",
            isNextEnabled: true,
          );
        }

        if (controller.currentStep.value == controller.totalSteps) {
          return const SizedBox.shrink();
        }

        return WizardBottomBar(
          onNext: controller.nextStep,
          onBack: controller.currentStep.value > 1
              ? controller.previousStep
              : null,
          isNextEnabled: controller.canGoNext,
          nextLabel: controller.currentStep.value == 11
              ? "See Results"
              : "Next",
        );
      }),
    );
  }
}
