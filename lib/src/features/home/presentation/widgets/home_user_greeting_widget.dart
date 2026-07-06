import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../../auth/presentation/cubit/user_profile_cubit.dart';
import '../../../auth/presentation/cubit/user_profile_state.dart';

class HomeUserGreetingWidget extends StatelessWidget {
  const HomeUserGreetingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return BlocBuilder<UserProfileCubit, UserProfileState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              'Profil yuklanmoqda...',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: colors.textSecondary,
              ),
            ),
          );
        }

        if (state.username == null) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text(
            'Salom, ${state.username}!',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: colors.textPrimary,
            ),
          ),
        );
      },
    );
  }
}
