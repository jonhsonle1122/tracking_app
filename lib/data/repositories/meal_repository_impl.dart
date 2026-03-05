import 'package:tracking_meal/data/models/meal_model.dart';
import 'package:tracking_meal/domain/entities/food_log.dart';
import 'package:tracking_meal/domain/entities/meal.dart';
import 'package:tracking_meal/domain/repositories/meal_repository.dart';

class MealRepositoryImpl implements MealRepository {
  final List<MealModel> _meals = [];

  @override
  List<Meal> getMeals() => List<Meal>.unmodifiable(_meals);

  @override
  Future<void> initMeals(int mealsPerDay, double dailyTargetCalories) async {
    _meals.clear();
    final double perMeal = dailyTargetCalories / mealsPerDay;

    final List<String> defaultNames = <String>[
      'Breakfast',
      'Lunch',
      'Dinner',
      'Snack 1',
      'Snack 2',
      'Snack 3',
    ];

    for (int i = 0; i < mealsPerDay; i++) {
      _meals.add(
        MealModel(
          mealName: defaultNames[i],
          targetCalories: perMeal,
          foods: <FoodLog>[],
        ),
      );
    }
  }

  @override
  Future<void> addFoodToMeal(String mealName, FoodLog foodLog) async {
    final int index =
        _meals.indexWhere((MealModel m) => m.mealName == mealName);
    if (index == -1) return;
    final MealModel meal = _meals[index];
    final List<FoodLog> updatedFoods = List<FoodLog>.from(meal.foods)
      ..add(foodLog);
    _meals[index] = meal.copyWith(foods: updatedFoods);
  }
}

