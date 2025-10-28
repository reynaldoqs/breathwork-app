import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:ai_breathing_app/core/domain/entities/user.dart';
import 'package:ai_breathing_app/core/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class AuthSignInUseCase {
  final AuthRepository repository;
  AuthSignInUseCase(this.repository);

  Future<Either<Failure, User>> call({
    required String email,
    required String password,
  }) async {
    return repository.signIn(email: email, password: password);
  }
}
