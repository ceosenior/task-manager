import 'package:equatable/equatable.dart';

class UserProfileState extends Equatable {
  const UserProfileState({
    this.username,
    this.isLoading = true,
    this.errorMessage,
  });

  final String? username;
  final bool isLoading;
  final String? errorMessage;

  UserProfileState copyWith({
    String? username,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return UserProfileState(
      username: username ?? this.username,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [username, isLoading, errorMessage];
}
