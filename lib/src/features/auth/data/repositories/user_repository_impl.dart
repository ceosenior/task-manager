import '../../domain/entities/user_profile_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_data_source.dart';

class UserRepositoryImpl implements UserRepository {
  UserRepositoryImpl({required this._dataSource});

  final UserDataSource _dataSource;

  @override
  Future<void> saveUserProfile({
    required String uid,
    required String username,
    bool isAnonymous = false,
  }) =>
      _dataSource.saveUserProfile(
        uid: uid,
        username: username,
        isAnonymous: isAnonymous,
      );

  @override
  Stream<UserProfileEntity?> watchUserProfile(String uid) =>
      _dataSource.watchUserProfile(uid);
}
