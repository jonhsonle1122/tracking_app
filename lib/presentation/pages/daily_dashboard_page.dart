import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tracking_meal/presentation/controllers/meal_controller.dart';
import 'package:tracking_meal/presentation/controllers/nutrition_controller.dart';
import 'package:tracking_meal/presentation/controllers/user_controller.dart';
import 'package:tracking_meal/presentation/widgets/calorie_progress_bar.dart';
import 'package:tracking_meal/presentation/widgets/meal_card.dart';
import 'package:tracking_meal/routes/app_routes.dart';

class DailyDashboardPage extends StatelessWidget {
  const DailyDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final UserController userController = Get.find<UserController>();
    final MealController mealController = Get.find<MealController>();
    final NutritionController nutritionController =
        Get.find<NutritionController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Calories'),
        actions: <Widget>[
          IconButton(
            onPressed: () {
              Get.offAllNamed(AppRoutes.userSetup);
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: Obx(
        () {
          nutritionController
              .updateSummary(userController.targetCalories.value);
          final meals = mealController.meals;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: <Widget>[
                CalorieProgressBar(
                  target: nutritionController.targetCalories.value,
                  consumed: nutritionController.consumedCalories.value,
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: meals.length,
                    itemBuilder: (BuildContext context, int index) {
                      final meal = meals[index];
                      return MealCard(
                        meal: meal,
                        onAddFood: () {
                          Get.toNamed(
                            AppRoutes.foodSearch,
                            arguments: meal.mealName,
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

