import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../config/router/app_routes.dart';
import '../../../../../core/theme/app_color_scheme.dart';
import '../../../domain/repositories/user_repository.dart';
import 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit({
    required this._userRepository,
  }) : super(SignupInitialState());

  final UserRepository _userRepository;

  Future<void> signup({
    required String username,
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    try {
      emit(SignupLoadingState());
      final trimmedUsername = username.trim();

      final result = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      if (result.user != null) {
        await _userRepository.saveUserProfile(
          uid: result.user!.uid,
          username: trimmedUsername,
        );

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Muvaffaqiyatli ro\'yxatdan o\'tdingiz'),
              backgroundColor: context.appColors.primary,
            ),
          );
          context.go(AppRoutes.instance.home);
        }
        emit(SignupSuccessState());
      } else {
        emit(SignupErrorState(error: 'Ro\'yxatdan o\'tish amalga oshmadi'));
      }
    } on FirebaseAuthException catch (error) {
      emit(SignupErrorState(error: error.message ?? 'Ro\'yxatdan o\'tish amalga oshmadi'));
    } catch (error) {
      emit(SignupErrorState(error: error.toString()));
    }
  }

  Future<void> signInAnonymously({required BuildContext context}) async {
    try {
      emit(SignupLoadingState());
      final result = await FirebaseAuth.instance.signInAnonymously();

      if (result.user != null) {
        await _userRepository.saveUserProfile(
          uid: result.user!.uid,
          username: 'Mehmon',
          isAnonymous: true,
        );

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Mehmon sifatida kirdingiz'),
              backgroundColor: context.appColors.primary,
            ),
          );
          context.go(AppRoutes.instance.home);
        }
        emit(SignupSuccessState());
      } else {
        emit(SignupErrorState(error: 'Mehmon sifatida kirish amalga oshmadi'));
      }
    } on FirebaseAuthException catch (error) {
      emit(SignupErrorState(error: error.message ?? 'Mehmon sifatida kirish amalga oshmadi'));
    } catch (error) {
      emit(SignupErrorState(error: error.toString()));
    }
  }
}
