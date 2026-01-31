import 'package:get/get.dart';
import 'package:flutter/material.dart';

class MealPlannerWizardController extends GetxController {
  // Navigation
  var currentStep = 1.obs;
  final int totalSteps = 12;
  final PageController pageController = PageController();

  // Step 1: Gender
  var gender = ''.obs; // Male, Female, Other

  // Step 2: Age
  var dob = Rx<DateTime?>(null);

  int get age {
    if (dob.value == null) return 0;
    final now = DateTime.now();
    int age = now.year - dob.value!.year;
    if (now.month < dob.value!.month ||
        (now.month == dob.value!.month && now.day < dob.value!.day)) {
      age--;
    }
    return age;
  }

  // Step 3: Measurements
  var height = 0.0.obs;
  RxString heightUnit = 'cm'.obs; //cm/ft
  var weight = 0.0.obs;
  RxString weightUnit = 'kg'.obs; //lg/lbs

  // Step 4: Primary Goal
  var primaryGoal = ''.obs; // Lose Weight, Maintain Weight, Gain Weight

  // Step 5: Target Weight
  var targetWeight = 0.0.obs;

  // Step 6: Pace
  var weightLossPace = 'Medium'.obs; // Slow, Medium, Fast

  // Step 7: Activity Level
  var activityLevel = 'Sedentary'
      .obs; // Sedentary, Lightly active, Moderately active, Very active, Extra active

  // Step 8: Diet Preference
  var dietType = 'Non-vegetarian'.obs;

  // Step 9: Allergies & Dislikes
  var allergies = <String>[].obs;
  var dislikes = <String>[].obs;

  // Step 10: Preferences & Budget
  var selectedCuisines = <String>[].obs;
  var selectedHealthGoals = <String>[].obs;
  var cookingTime = '15-30 mins easy'.obs;
  var kitchenSetup = 'Full Kitchen'.obs;
  var cookingFrequency = 'Daily 3 meals'.obs;
  var weekdayDietPreference = <String, String>{
    'Mon': 'Non-Veg',
    'Tue': 'Non-Veg',
    'Wed': 'Non-Veg',
    'Thu': 'Non-Veg',
    'Fri': 'Non-Veg',
    'Sat': 'Non-Veg',
    'Sun': 'Non-Veg',
  }.obs;
  var weeklyBudget = 2000.0.obs; // 0-10000

  // Step 11: Cooking Skill
  var cookingSkill = 'Can make noodles'.obs;

  // Meal Count Helper
  int get totalWeeklyMeals {
    final frequency = cookingFrequency.value;
    switch (frequency) {
      case 'Daily 3 meals':
        return 21;
      case 'Daily 2 meals':
        return 14;
      case '5 times a week':
        return 5;
      case '3 times a week':
        return 3;
      case 'Weekend only':
        return 2;
      case 'Once a week':
        return 1;
      default:
        return 21;
    }
  }

  // Logic
  bool get canGoNext {
    switch (currentStep.value) {
      case 1:
        return gender.isNotEmpty;
      case 2:
        return dob.value != null;
      case 3:
        return height.value > 0 && weight.value > 0;
      case 4:
        return primaryGoal.isNotEmpty;
      case 5:
        return targetWeight.value > 0;
      case 6:
        return weightLossPace.isNotEmpty;
      case 7:
        return activityLevel.isNotEmpty;
      case 8:
        return dietType.isNotEmpty;
      // Step 9 and 10 might be optional or have defaults
      case 11:
        return cookingSkill.isNotEmpty;
      default:
        return true;
    }
  }

  void nextStep() {
    if (currentStep.value < totalSteps) {
      // Step 4 is Goal (index 3). Step 5 is Target Weight (index 4).
      if (currentStep.value == 4 && primaryGoal.value == 'Maintain Weight') {
        currentStep.value += 2; // Move to Step 7
        pageController.animateToPage(
          6,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeInOut,
        );
      } else if (currentStep.value == 11) {
        currentStep.value++;
        pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
        calculateResults();
      } else {
        currentStep.value++;
        pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  void previousStep() {
    if (currentStep.value > 1) {
      if (currentStep.value == 6 && primaryGoal.value == 'Maintain Weight') {
        currentStep.value -= 2; // Move to Step 3
        pageController.animateToPage(
          3,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeInOut,
        );
      } else {
        currentStep.value--;
        pageController.previousPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  // Phase 3: Calculation & Results
  var isCalculating = false.obs;
  var results = RxMap<String, dynamic>({});

  Future<void> calculateResults() async {
    isCalculating.value = true;
    // Simulate API call
    // await Future.delayed(const Duration(seconds: 2));

    // Mock calculations
    double bmi = weight.value / ((height.value / 100) * (height.value / 100));
    double bmr = gender.value == 'Male'
        ? 88.362 +
              (13.397 * weight.value) +
              (4.799 * height.value) -
              (5.677 * age)
        : 447.593 +
              (9.247 * weight.value) +
              (3.098 * height.value) -
              (4.330 * age);

    double multiplier = 1.2;
    if (activityLevel.value == 'Light') multiplier = 1.375;
    if (activityLevel.value == 'Moderate') multiplier = 1.55;
    if (activityLevel.value == 'Active') multiplier = 1.725;
    if (activityLevel.value == 'Very Active') multiplier = 1.9;

    double tdee = bmr * multiplier;
    double dailyGoal = primaryGoal.value == 'Lose Weight'
        ? tdee - 500
        : (primaryGoal.value == 'Gain Weight' ? tdee + 500 : tdee);

    results.value = {
      'bmi': bmi.toStringAsFixed(1),
      'bmi_status': bmi < 18.5
          ? 'Underweight'
          : (bmi < 25 ? 'Normal' : 'Overweight'),
      'bmr': bmr.round(),
      'tdee': tdee.round(),
      'daily_goal': dailyGoal.round(),
      'protein': (weight.value * 2.2).round(), // 2.2g per kg rule of thumb
    };

    isCalculating.value = false;
  }

  void reset() {
    currentStep.value = 1;
    gender.value = '';
    dob.value = null;
    height.value = 0.0;
    weight.value = 0.0;
    primaryGoal.value = '';
    targetWeight.value = 0.0;
    weightLossPace.value = 'Moderate';
    activityLevel.value = 'Sedentary';
    dietType.value = 'Non-vegetarian';
    allergies.clear();
    dislikes.clear();
    selectedCuisines.clear();
    selectedHealthGoals.clear();
    cookingTime.value = '15-30 mins';
    kitchenSetup.value = 'Full Kitchen';
    cookingFrequency.value = 'Daily 3 meals';
    weeklyBudget.value = 2000.0;
    cookingSkill.value = 'Me Makes Noodles';
    results.clear();
  }
}
