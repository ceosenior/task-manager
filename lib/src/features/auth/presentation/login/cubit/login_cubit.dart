import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../config/router/app_routes.dart';
import '../../../../../core/theme/app_color_scheme.dart';
import '../../../domain/repositories/user_repository.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({
    required this._userRepository,
  }) : super(LoginInitialState());

  final UserRepository _userRepository;

  Future<void> login({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    try {
      emit(LoginLoadingState());
      final result = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      if (result.user != null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Muvaffaqiyatli kirdingiz'),
              backgroundColor: context.appColors.primary,
            ),
          );
          context.go(AppRoutes.instance.home);
        }
        emit(LoginSuccessState());
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Foydalanuvchi topilmadi'),
              backgroundColor: context.appColors.error,
            ),
          );
        }
        emit(LoginErrorState(error: 'Foydalanuvchi topilmadi'));
      }
    } on FirebaseAuthException catch (error) {
      emit(LoginErrorState(error: error.message));
    } catch (error) {
      emit(LoginErrorState(error: error.toString()));
    }
  }

  Future<void> signInAnonymously({required BuildContext context}) async {
    try {
      emit(LoginLoadingState());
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
        emit(LoginSuccessState());
      } else {
        emit(LoginErrorState(error: 'Mehmon sifatida kirish amalga oshmadi'));
      }
    } on FirebaseAuthException catch (error) {
      emit(LoginErrorState(error: error.message));
    } catch (error) {
      emit(LoginErrorState(error: error.toString()));
    }
  }
}
