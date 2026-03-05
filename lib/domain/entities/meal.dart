import 'food_log.dart';

class Meal {
  final String mealName;
  final double targetCalories;
  final List<FoodLog> foods;

  const Meal({
    required this.mealName,
    required this.targetCalories,
    required this.foods,
  });

  double get consumedCalories =>
      foods.fold(0, (sum, log) => sum + log.calories);
}

