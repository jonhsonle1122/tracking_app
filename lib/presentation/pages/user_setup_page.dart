import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tracking_meal/domain/entities/user_profile.dart';
import 'package:tracking_meal/presentation/controllers/meal_controller.dart';
import 'package:tracking_meal/presentation/controllers/nutrition_controller.dart';
import 'package:tracking_meal/presentation/controllers/user_controller.dart';
import 'package:tracking_meal/routes/app_routes.dart';

class UserSetupPage extends StatelessWidget {
  const UserSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final UserController userController = Get.find<UserController>();
    final MealController mealController = Get.find<MealController>();
    final NutritionController nutritionController =
        Get.find<NutritionController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Setup'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Obx(
          () => Column(
            children: <Widget>[
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Cân nặng (kg)',
                ),
                onChanged: (String v) {
                  userController.weightKg.value =
                      double.tryParse(v) ?? userController.weightKg.value;
                },
              ),
              const SizedBox(height: 8),
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Chiều cao (cm)',
                ),
                onChanged: (String v) {
                  userController.heightCm.value =
                      double.tryParse(v) ?? userController.heightCm.value;
                },
              ),
              const SizedBox(height: 8),
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tuổi',
                ),
                onChanged: (String v) {
                  userController.age.value =
                      int.tryParse(v) ?? userController.age.value;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<Gender>(
                value: userController.gender.value,
                decoration: const InputDecoration(labelText: 'Giới tính'),
                items: const <DropdownMenuItem<Gender>>[
                  DropdownMenuItem<Gender>(
                    value: Gender.male,
                    child: Text('Nam'),
                  ),
                  DropdownMenuItem<Gender>(
                    value: Gender.female,
                    child: Text('Nữ'),
                  ),
                ],
                onChanged: (Gender? value) {
                  if (value != null) {
                    userController.gender.value = value;
                  }
                },
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<ActivityLevel>(
                value: userController.activityLevel.value,
                decoration: const InputDecoration(labelText: 'Mức vận động'),
                items: const <DropdownMenuItem<ActivityLevel>>[
                  DropdownMenuItem<ActivityLevel>(
                    value: ActivityLevel.sedentary,
                    child: Text('Sedentary'),
                  ),
                  DropdownMenuItem<ActivityLevel>(
                    value: ActivityLevel.light,
                    child: Text('Light'),
                  ),
                  DropdownMenuItem<ActivityLevel>(
                    value: ActivityLevel.moderate,
                    child: Text('Moderate'),
                  ),
                  DropdownMenuItem<ActivityLevel>(
                    value: ActivityLevel.heavy,
                    child: Text('Heavy'),
                  ),
                ],
                onChanged: (ActivityLevel? value) {
                  if (value != null) {
                    userController.activityLevel.value = value;
                  }
                },
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<Goal>(
                value: userController.goal.value,
                decoration: const InputDecoration(labelText: 'Mục tiêu'),
                items: const <DropdownMenuItem<Goal>>[
                  DropdownMenuItem<Goal>(
                    value: Goal.loseFat,
                    child: Text('Giảm mỡ'),
                  ),
                  DropdownMenuItem<Goal>(
                    value: Goal.gainMuscle,
                    child: Text('Tăng cơ'),
                  ),
                  DropdownMenuItem<Goal>(
                    value: Goal.maintain,
                    child: Text('Duy trì'),
                  ),
                ],
                onChanged: (Goal? value) {
                  if (value != null) {
                    userController.goal.value = value;
                  }
                },
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                value: userController.mealsPerDay.value,
                decoration:
                    const InputDecoration(labelText: 'Số bữa ăn trong ngày'),
                items: List<DropdownMenuItem<int>>.generate(
                  5,
                  (int index) => DropdownMenuItem<int>(
                    value: index + 2,
                    child: Text('${index + 2}'),
                  ),
                ),
                onChanged: (int? value) {
                  if (value != null) {
                    userController.mealsPerDay.value = value;
                  }
                },
              ),
              const SizedBox(height: 16),
              Obx(
                () => Text(
                  'Target: ${userController.targetCalories.value.toStringAsFixed(0)} kcal',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    await userController.saveProfile();
                    await mealController.initMeals(
                      userController.mealsPerDay.value,
                      userController.targetCalories.value,
                    );
                    nutritionController
                        .updateSummary(userController.targetCalories.value);
                    Get.offAllNamed(AppRoutes.dashboard);
                  },
                  child: const Text('Tiếp tục'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

