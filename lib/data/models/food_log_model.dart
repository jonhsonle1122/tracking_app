import 'package:tracking_meal/domain/entities/food.dart';
import 'package:tracking_meal/domain/entities/food_log.dart';

class FoodLogModel extends FoodLog {
  const FoodLogModel({
    required super.food,
    required super.grams,
    required super.calories,
  });

  factory FoodLogModel.fromFood(Food food, double grams) {
    final double calories = food.calories * grams / 100.0;
    return FoodLogModel(
      food: food,
      grams: grams,
      calories: calories,
    );
  }
}

