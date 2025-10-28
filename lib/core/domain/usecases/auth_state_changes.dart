import 'package:ai_breathing_app/core/domain/entities/user.dart';
import 'package:ai_breathing_app/core/domain/repositories/auth_repository.dart';

class AuthStateChangesUseCase {
  final AuthRepository repository;
  AuthStateChangesUseCase(this.repository);

  Stream<User?> call() {
    return repository.authStateChanges;
  }
}
