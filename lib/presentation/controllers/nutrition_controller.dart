import 'package:get/get.dart';
import 'package:tracking_meal/domain/usecases/get_daily_summary_usecase.dart';

class NutritionController extends GetxController {
  final GetDailySummaryUseCase getDailySummaryUseCase;

  NutritionController(this.getDailySummaryUseCase);

  final RxDouble targetCalories = 0.0.obs;
  final RxDouble consumedCalories = 0.0.obs;
  final RxDouble remainingCalories = 0.0.obs;

  void updateSummary(double target) {
    final summary = getDailySummaryUseCase(target);
    targetCalories.value = summary.targetCalories;
    consumedCalories.value = summary.consumedCalories;
    remainingCalories.value = summary.remainingCalories;
  }
}

