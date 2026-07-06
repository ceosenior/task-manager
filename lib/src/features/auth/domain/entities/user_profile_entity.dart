import 'package:equatable/equatable.dart';

class UserProfileEntity extends Equatable {
  const UserProfileEntity({
    required this.uid,
    required this.username,
    this.isAnonymous = false,
  });

  final String uid;
  final String username;
  final bool isAnonymous;

  @override
  List<Object?> get props => [uid, username, isAnonymous];
}
