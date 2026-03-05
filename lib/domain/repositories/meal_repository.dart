import '../entities/meal.dart';
import '../entities/food_log.dart';

abstract class MealRepository {
  List<Meal> getMeals();
  Future<void> initMeals(int mealsPerDay, double dailyTargetCalories);
  Future<void> addFoodToMeal(String mealName, FoodLog foodLog);
}

