import '../../domain/entities/user_profile_entity.dart';

abstract class UserDataSource {
  Future<void> saveUserProfile({
    required String uid,
    required String username,
    bool isAnonymous = false,
  });

  Stream<UserProfileEntity?> watchUserProfile(String uid);
}
