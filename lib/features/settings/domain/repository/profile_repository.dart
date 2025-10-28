import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/user_profile.dart';

abstract class ProfileRepository {
  Future<Either<Failure, UserProfile>> getProfile(String userId);
  Future<Either<Failure, UserProfile>> updateProfile(UserProfile profile);
  Future<Either<Failure, String>> uploadAvatar(String userId, String filePath);
  Future<Either<Failure, void>> deleteProfile(String userId);
}
