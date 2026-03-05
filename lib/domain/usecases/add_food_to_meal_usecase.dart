import 'package:tracking_meal/domain/entities/food_log.dart';
import 'package:tracking_meal/domain/repositories/meal_repository.dart';

class AddFoodToMealUseCase {
  final MealRepository mealRepository;

  const AddFoodToMealUseCase(this.mealRepository);

  Future<void> call(String mealName, FoodLog foodLog) {
    return mealRepository.addFoodToMeal(mealName, foodLog);
  }
}

