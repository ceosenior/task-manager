import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_profile_entity.dart';
import 'user_data_source.dart';

class UserDataSourceImpl implements UserDataSource {
  UserDataSourceImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  static const String _collectionName = 'users';

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection(_collectionName);

  @override
  Future<void> saveUserProfile({
    required String uid,
    required String username,
    bool isAnonymous = false,
  }) async {
    await _collection.doc(uid).set(
      {
        'username': username,
        'isAnonymous': isAnonymous,
        'createdAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  @override
  Stream<UserProfileEntity?> watchUserProfile(String uid) {
    return _collection.doc(uid).snapshots().map(_mapDocument);
  }

  UserProfileEntity? _mapDocument(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    if (!snapshot.exists) return null;

    final data = snapshot.data();
    if (data == null) return null;

    return UserProfileEntity(
      uid: snapshot.id,
      username: data['username'] as String? ?? 'Foydalanuvchi',
      isAnonymous: data['isAnonymous'] as bool? ?? false,
    );
  }
}
