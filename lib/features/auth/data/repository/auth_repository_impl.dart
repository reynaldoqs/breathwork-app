// import 'package:ai_breathing_app/core/errors/failures.dart';
// import 'package:ai_breathing_app/features/auth/data/datasources/auth_remote_data_source.dart';
// import 'package:ai_breathing_app/features/auth/domain/entities/user.dart';
// import 'package:ai_breathing_app/features/auth/domain/repository/auth_repository.dart';
// import 'package:fpdart/fpdart.dart';

// class AuthRepositoryImpl implements AuthRepository {
//   final AuthRemoteDataSource remoteDataSource;

//   AuthRepositoryImpl({required this.remoteDataSource});

//   @override
//   Future<Either<Failure, User>> signUp({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       final user = await remoteDataSource.signUp(
//         email: email,
//         password: password,
//       );
//       return Right(user);
//     } on ServerFailure catch (e) {
//       return Left(e);
//     }
//   }

//   @override
//   Future<Either<Failure, User>> signIn({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       final user = await remoteDataSource.signIn(
//         email: email,
//         password: password,
//       );
//       return Right(user);
//     } on ServerFailure catch (e) {
//       return Left(e);
//     }
//   }

//   @override
//   Future<Either<Failure, void>> signOut() async {
//     try {
//       await remoteDataSource.signOut();
//       return Right(null);
//     } on ServerFailure catch (e) {
//       return Left(e);
//     }
//   }

//   @override
//   Future<Either<Failure, User?>> getCurrentUser() async {
//     try {
//       final user = await remoteDataSource.getCurrentUser();
//       return Right(user);
//     } on ServerFailure catch (e) {
//       return Left(e);
//     }
//   }

//   @override
//   Stream<User?> get authStateChanges {
//     return remoteDataSource.authStateChanges;
//   }
// }
