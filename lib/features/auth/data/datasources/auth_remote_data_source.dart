// import 'package:ai_breathing_app/core/errors/failures.dart';
// import 'package:ai_breathing_app/features/auth/data/models/user_model.dart';
// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// abstract class AuthRemoteDataSource {
//   Future<UserModel> signIn({required String email, required String password});
//   Future<UserModel> signUp({required String email, required String password});
//   Future<void> signOut();
//   Future<UserModel?> getCurrentUser();
//   Stream<UserModel?> get authStateChanges;
// }

// class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
//   final SupabaseClient supabaseClient;

//   AuthRemoteDataSourceImpl({required this.supabaseClient});

//   @override
//   Future<UserModel> signIn({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       final response = await supabaseClient.auth.signInWithPassword(
//         email: email,
//         password: password,
//       );

//       final user = response.user;
//       if (user == null) {
//         throw Exception('User not found');
//       }
//       return UserModel.fromSupabaseUser(user);
//     } on AuthException catch (e) {
//       debugPrint(e.toString());
//       throw ServerFailure(message: e.message);
//     } catch (e) {
//       debugPrint(e.toString());
//       throw ServerFailure(message: e.toString());
//     }
//   }

//   @override
//   Future<UserModel> signUp({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       final response = await supabaseClient.auth.signUp(
//         email: email,
//         password: password,
//       );
//       final user = response.user;
//       if (user == null) {
//         throw Exception('User not found');
//       }
//       return UserModel.fromSupabaseUser(user);
//     } on AuthException catch (e) {
//       debugPrint(e.toString());
//       throw ServerFailure(message: e.message);
//     } catch (e) {
//       debugPrint(e.toString());
//       throw ServerFailure(message: e.toString());
//     }
//   }

//   @override
//   Future<void> signOut() async {
//     try {
//       await supabaseClient.auth.signOut();
//     } catch (e) {
//       debugPrint(e.toString());
//       throw ServerFailure(message: e.toString());
//     }
//   }

//   @override
//   Future<UserModel?> getCurrentUser() async {
//     try {
//       final user = supabaseClient.auth.currentUser;
//       if (user == null) {
//         return null;
//       }
//       return UserModel.fromSupabaseUser(user);
//     } on AuthException catch (e) {
//       debugPrint(e.toString());
//       throw ServerFailure(message: e.message);
//     } catch (e) {
//       debugPrint(e.toString());
//       throw ServerFailure(message: e.toString());
//     }
//   }

//   @override
//   Stream<UserModel?> get authStateChanges {
//     print("[LVL 0]authStateChanges is called");
//     return supabaseClient.auth.onAuthStateChange.map((event) {
//       print("[LVL 1]event: $event");
//       print("[LVL 1]event.session: ${event.session}");
//       final user = event.session?.user;
//       if (user == null) {
//         print("[LVL 1]user is null");
//         return null;
//       }
//       print("[LVL 1]user is not null");
//       return UserModel.fromSupabaseUser(user);
//     });
//   }
// }
