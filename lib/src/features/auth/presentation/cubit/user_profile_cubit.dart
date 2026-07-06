import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../../domain/repositories/user_repository.dart';
import 'user_profile_state.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  UserProfileCubit({required this._userRepository})
      : super(const UserProfileState());

  final UserRepository _userRepository;
  StreamSubscription<UserProfileEntity?>? _profileSubscription;

  void init() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      emit(state.copyWith(isLoading: false, username: null));
      return;
    }

    emit(state.copyWith(isLoading: true, clearError: true));
    _profileSubscription?.cancel();
    _profileSubscription = _userRepository.watchUserProfile(user.uid).listen(
      (profile) {
        emit(
          state.copyWith(
            username: profile?.username,
            isLoading: false,
            clearError: true,
          ),
        );
      },
      onError: (Object error) {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: error.toString(),
          ),
        );
      },
    );
  }

  void refresh() => init();

  Future<void> reset() async {
    await _profileSubscription?.cancel();
    _profileSubscription = null;
    emit(const UserProfileState());
  }

  @override
  Future<void> close() {
    _profileSubscription?.cancel();
    return super.close();
  }
}
