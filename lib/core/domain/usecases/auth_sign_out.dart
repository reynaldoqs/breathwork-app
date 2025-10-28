import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:ai_breathing_app/core/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class AuthSignOutUseCase {
  final AuthRepository repository;
  AuthSignOutUseCase(this.repository);

  Future<Either<Failure, void>> call() async {
    return repository.signOut();
  }
}
