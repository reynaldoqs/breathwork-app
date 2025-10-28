import 'package:fpdart/fpdart.dart';
import 'package:ai_breathing_app/core/domain/entities/user.dart';
import 'package:ai_breathing_app/core/errors/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> signIn({
    required String email,
    required String password,
  });
  Future<Either<Failure, User>> signUp({
    required String email,
    required String password,
  });
  Future<Either<Failure, void>> signOut();
  Stream<User?> get authStateChanges;
}
