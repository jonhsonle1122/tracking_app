import '../entities/user_profile.dart';

abstract class UserRepository {
  UserProfile? getUserProfile();
  Future<void> saveUserProfile(UserProfile profile);
}

