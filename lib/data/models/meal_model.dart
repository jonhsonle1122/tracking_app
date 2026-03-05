import 'package:tracking_meal/domain/entities/food_log.dart';
import 'package:tracking_meal/domain/entities/meal.dart';

class MealModel extends Meal {
  const MealModel({
    required super.mealName,
    required super.targetCalories,
    required super.foods,
  });

  MealModel copyWith({
    String? mealName,
    double? targetCalories,
    List<FoodLog>? foods,
  }) {
    return MealModel(
      mealName: mealName ?? this.mealName,
      targetCalories: targetCalories ?? this.targetCalories,
      foods: foods ?? this.foods,
    );
  }
}

