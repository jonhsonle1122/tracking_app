import 'package:tracking_meal/domain/repositories/meal_repository.dart';

class DailySummary {
  final double targetCalories;
  final double consumedCalories;
  final double remainingCalories;

  const DailySummary({
    required this.targetCalories,
    required this.consumedCalories,
    required this.remainingCalories,
  });
}

class GetDailySummaryUseCase {
  final MealRepository mealRepository;

  const GetDailySummaryUseCase(this.mealRepository);

  DailySummary call(double targetCalories) {
    final meals = mealRepository.getMeals();
    final double consumed = meals.fold<double>(
      0,
      (double sum, meal) => sum + meal.consumedCalories,
    );
    final double remaining = targetCalories - consumed;
    return DailySummary(
      targetCalories: targetCalories,
      consumedCalories: consumed,
      remainingCalories: remaining,
    );
  }
}

