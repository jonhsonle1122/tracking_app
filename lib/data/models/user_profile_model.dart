import 'package:tracking_meal/domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.weightKg,
    required super.heightCm,
    required super.age,
    required super.gender,
    required super.activityLevel,
    required super.goal,
    required super.mealsPerDay,
  });
}

