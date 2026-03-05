import 'package:get/get.dart';
import 'package:tracking_meal/domain/entities/food_log.dart';
import 'package:tracking_meal/domain/entities/meal.dart';
import 'package:tracking_meal/domain/repositories/meal_repository.dart';
import 'package:tracking_meal/domain/usecases/add_food_to_meal_usecase.dart';

class MealController extends GetxController {
  final MealRepository mealRepository;
  final AddFoodToMealUseCase addFoodToMealUseCase;

  MealController({
    required this.mealRepository,
    required this.addFoodToMealUseCase,
  });

  final RxList<Meal> meals = <Meal>[].obs;

  void loadMeals() {
    meals.assignAll(mealRepository.getMeals());
  }

  Future<void> initMeals(int mealsPerDay, double dailyTargetCalories) async {
    await mealRepository.initMeals(mealsPerDay, dailyTargetCalories);
    loadMeals();
  }

  Future<void> addFood(String mealName, FoodLog foodLog) async {
    await addFoodToMealUseCase(mealName, foodLog);
    loadMeals();
  }
}

