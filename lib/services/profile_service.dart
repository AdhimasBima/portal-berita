import '../models/user_profile.dart';
import 'auth_service.dart';

class ProfileService {
  final AuthService _authService = AuthService();

  // Create profile (already done in auth service)
  Future<void> createProfile(UserProfile profile) async {
    try {
      // Profile sudah dibuat di AuthService
    } catch (e) {
      throw 'Error creating profile: $e';
    }
  }

  // Read profile
  Future<UserProfile?> getProfile(String uid) async {
    try {
      final userData = await _authService.getUserProfile(uid);
      if (userData != null) {
        return UserProfile.fromMap(userData);
      }
      return null;
    } catch (e) {
      throw 'Error getting profile: $e';
    }
  }

  // Update profile
  Future<void> updateProfile({
    required String uid,
    required String fullName,
    required String phone,
    required String bio,
    required String photoUrl,
  }) async {
    try {
      await _authService.updateUserProfile(
        uid: uid,
        data: {
          'fullName': fullName,
          'phone': phone,
          'bio': bio,
          'photoUrl': photoUrl,
        },
      );
    } catch (e) {
      throw 'Error updating profile: $e';
    }
  }

  // Delete profile (optional)
  Future<void> deleteProfile(String uid) async {
    try {
      // For now, just logout the user
      await _authService.logout();
    } catch (e) {
      throw 'Error deleting profile: $e';
    }
  }

  // Get all profiles (for admin purposes)
  Future<List<UserProfile>> getAllProfiles() async {
    try {
      return [];
    } catch (e) {
      throw 'Error getting profiles: $e';
    }
  }
}
