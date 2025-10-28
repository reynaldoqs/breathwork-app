import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModel> getProfile(String userId);
  Future<UserProfileModel> updateProfile(UserProfileModel profile);
  Future<String> uploadAvatar(String userId, String filePath);
  Future<void> deleteProfile(String userId);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final SupabaseClient supabaseClient;

  ProfileRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<UserProfileModel> getProfile(String userId) async {
    try {
      final response = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', userId)
          .single();

      return UserProfileModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to get profile: $e');
    }
  }

  @override
  Future<UserProfileModel> updateProfile(UserProfileModel profile) async {
    try {
      final response = await supabaseClient
          .from('profiles')
          .update({
            'first_name': profile.firstName,
            'last_name': profile.lastName,
            'bio': profile.bio,
            'date_of_birth': profile.dateOfBirth?.toIso8601String(),
            'phone_number': profile.phoneNumber,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', profile.id)
          .select()
          .single();

      return UserProfileModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  @override
  Future<String> uploadAvatar(String userId, String filePath) async {
    try {
      final fileName = '$userId-${DateTime.now().millisecondsSinceEpoch}.jpg';

      await supabaseClient.storage
          .from('avatars')
          .upload(fileName, File(filePath));

      final avatarUrl = supabaseClient.storage
          .from('avatars')
          .getPublicUrl(fileName);

      // Update profile with new avatar URL
      await supabaseClient
          .from('profiles')
          .update({
            'avatar_url': avatarUrl,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', userId);

      return avatarUrl;
    } catch (e) {
      throw Exception('Failed to upload avatar: $e');
    }
  }

  @override
  Future<void> deleteProfile(String userId) async {
    try {
      await supabaseClient.from('profiles').delete().eq('id', userId);
    } catch (e) {
      throw Exception('Failed to delete profile: $e');
    }
  }
}
