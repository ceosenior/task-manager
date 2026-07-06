import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_color_scheme.dart';
import '../../core/widgets/app_button.dart';
import '../auth/presentation/cubit/user_profile_cubit.dart';
import '../auth/presentation/cubit/user_profile_state.dart';
import '../home/presentation/cubit/home_cubit.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final homeCubit = context.read<HomeCubit>();
    final profileCubit = context.read<UserProfileCubit>();

    await homeCubit.reset();
    await profileCubit.reset();
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: BlocBuilder<UserProfileCubit, UserProfileState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: colors.primaryLight,
                  child: Text(
                    (state.username ?? 'U').substring(0, 1).toUpperCase(),
                    style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: colors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  state.username ?? 'Foydalanuvchi',
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  user?.email ?? 'Mehmon hisobi',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                AppButton(
                  onPressed: () => _logout(context),
                  text: 'Chiqish',
                  backgroundColor: colors.error,
                  foregroundColor: colors.onPrimary,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
