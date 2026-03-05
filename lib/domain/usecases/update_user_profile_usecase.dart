import 'package:tracking_meal/domain/entities/user_profile.dart';
import 'package:tracking_meal/domain/repositories/user_repository.dart';

class UpdateUserProfileUseCase {
  final UserRepository repository;

  const UpdateUserProfileUseCase(this.repository);

  Future<void> call(UserProfile profile) async {
    await repository.saveUserProfile(profile);
  }
}

