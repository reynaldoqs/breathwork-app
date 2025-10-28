import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/user_profile.dart';
import '../repository/profile_repository.dart';

class UpdateProfile {
  final ProfileRepository repository;

  UpdateProfile(this.repository);

  Future<Either<Failure, UserProfile>> call(UserProfile profile) async {
    return await repository.updateProfile(profile);
  }
}
