enum Gender { male, female }

enum ActivityLevel { sedentary, light, moderate, heavy }

enum Goal { loseFat, gainMuscle, maintain }

class UserProfile {
  final double weightKg;
  final double heightCm;
  final int age;
  final Gender gender;
  final ActivityLevel activityLevel;
  final Goal goal;
  final int mealsPerDay;

  const UserProfile({
    required this.weightKg,
    required this.heightCm,
    required this.age,
    required this.gender,
    required this.activityLevel,
    required this.goal,
    required this.mealsPerDay,
  });
}

