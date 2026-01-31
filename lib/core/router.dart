import 'package:go_router/go_router.dart';
import 'package:anyfest/features/home/pages/home_page.dart';
import 'package:anyfest/features/meal_planner/pages/meal_planner_wizard_page.dart';
import 'package:anyfest/features/meal_planner/pages/weekly_meal_planner_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: HomePage.routeName,
    routes: [
      GoRoute(
        path: HomePage.routeName,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: MealPlannerWizardPage.routeName,
        builder: (context, state) => const MealPlannerWizardPage(),
      ),
      GoRoute(
        path: WeeklyMealPlannerPage.routeName,
        builder: (context, state) => const WeeklyMealPlannerPage(),
      ),
    ],
  );
}
