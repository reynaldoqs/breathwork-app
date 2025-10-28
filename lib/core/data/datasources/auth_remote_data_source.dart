import 'package:ai_breathing_app/core/data/models/user_model.dart';
import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signIn({required String email, required String password});
  Future<UserModel> signUp({required String email, required String password});
  Future<void> signOut();
  Stream<UserModel?> get authStateChanges;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;

  AuthRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final user = response.user;
      if (user == null) {
        throw Exception('User not found');
      }
      return UserModel.fromSupabaseUser(user);
    } on AuthException catch (e) {
      debugPrint(e.toString());
      throw ServerFailure(message: e.message);
    } catch (e) {
      debugPrint(e.toString());
      throw ServerFailure(message: e.toString());
    }
  }

  @override
  Future<UserModel> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signUp(
        email: email,
        password: password,
      );
      final user = response.user;
      if (user == null) {
        throw Exception('User not found');
      }
      return UserModel.fromSupabaseUser(user);
    } on AuthException catch (e) {
      debugPrint(e.toString());
      throw ServerFailure(message: e.message);
    } catch (e) {
      debugPrint(e.toString());
      throw ServerFailure(message: e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await supabaseClient.auth.signOut();
    } catch (e) {
      debugPrint(e.toString());
      throw ServerFailure(message: e.toString());
    }
  }

  @override
  Stream<UserModel?> get authStateChanges {
    return supabaseClient.auth.onAuthStateChange.map((event) {
      final user = event.session?.user;
      if (user == null) {
        return null;
      }

      return UserModel.fromSupabaseUser(user);
    });
  }
}
