import 'package:tracking_meal/domain/entities/user_profile.dart';

class CalorieCalculator {
  static double bmr(UserProfile profile) {
    final double w = profile.weightKg;
    final double h = profile.heightCm;
    final int a = profile.age;

    final double base = 10 * w + 6.25 * h - 5 * a;

    if (profile.gender == Gender.male) {
      return base + 5;
    } else {
      return base - 161;
    }
  }

  static double activityFactor(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentary:
        return 1.2;
      case ActivityLevel.light:
        return 1.375;
      case ActivityLevel.moderate:
        return 1.55;
      case ActivityLevel.heavy:
        return 1.725;
    }
  }

  static double tdee(UserProfile profile) {
    final double b = bmr(profile);
    return b * activityFactor(profile.activityLevel);
  }

  static double targetCalories(UserProfile profile) {
    final double t = tdee(profile);
    switch (profile.goal) {
      case Goal.loseFat:
        return t - 500;
      case Goal.gainMuscle:
        return t + 300;
      case Goal.maintain:
        return t;
    }
  }
}

