import 'package:get/get.dart';
import 'package:tracking_meal/core/utils/calorie_calculator.dart';
import 'package:tracking_meal/domain/entities/user_profile.dart';
import 'package:tracking_meal/domain/repositories/user_repository.dart';
import 'package:tracking_meal/domain/usecases/update_user_profile_usecase.dart';

class UserController extends GetxController {
  final UpdateUserProfileUseCase updateUserProfileUseCase;
  final UserRepository userRepository;

  UserController({
    required this.updateUserProfileUseCase,
    required this.userRepository,
  });

  final RxDouble weightKg = 70.0.obs;
  final RxDouble heightCm = 170.0.obs;
  final RxInt age = 25.obs;
  final Rx<Gender> gender = Gender.male.obs;
  final Rx<ActivityLevel> activityLevel = ActivityLevel.moderate.obs;
  final Rx<Goal> goal = Goal.maintain.obs;
  final RxInt mealsPerDay = 3.obs;

  final RxDouble targetCalories = 0.0.obs;

  @override
  void onInit() {
    final UserProfile? saved = userRepository.getUserProfile();
    if (saved != null) {
      weightKg.value = saved.weightKg;
      heightCm.value = saved.heightCm;
      age.value = saved.age;
      gender.value = saved.gender;
      activityLevel.value = saved.activityLevel;
      goal.value = saved.goal;
      mealsPerDay.value = saved.mealsPerDay;
      targetCalories.value = CalorieCalculator.targetCalories(saved);
    }
    super.onInit();
  }

  Future<void> saveProfile() async {
    final profile = UserProfile(
      weightKg: weightKg.value,
      heightCm: heightCm.value,
      age: age.value,
      gender: gender.value,
      activityLevel: activityLevel.value,
      goal: goal.value,
      mealsPerDay: mealsPerDay.value,
    );
    targetCalories.value = CalorieCalculator.targetCalories(profile);
    await updateUserProfileUseCase(profile);
  }
}

