import 'package:tracking_meal/domain/entities/user_profile.dart';
import 'package:tracking_meal/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  UserProfile? _profile;

  @override
  UserProfile? getUserProfile() => _profile;

  @override
  Future<void> saveUserProfile(UserProfile profile) async {
    _profile = profile;
  }
}

