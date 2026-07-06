import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../../../core/widgets/app_divider_label.dart';
import '../../../../core/widgets/app_link_text.dart';
import 'anonymous_sign_in_button.dart';

class LoginAnotherOptionsWidget extends StatelessWidget {
  const LoginAnotherOptionsWidget({
    super.key,
    required this.signInOrUpNavigation,
    required this.isRegisterScreen,
    this.anonymousTap,
  });

  final VoidCallback signInOrUpNavigation;
  final bool isRegisterScreen;
  final Future<void> Function()? anonymousTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          const SizedBox(height: 24),
          const AppDividerLabel(label: 'yoki davom eting'),
          const SizedBox(height: 16),
          AnonymousSignInButton(onTap: anonymousTap),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isRegisterScreen
                    ? 'Hisobingiz bormi? '
                    : 'Hisobingiz yo\'qmi? ',
                style: GoogleFonts.inter(
                  color: colors.textSecondary,
                  fontSize: 14,
                ),
              ),
              AppLinkText(
                text: isRegisterScreen ? 'Kirish' : 'Ro\'yxatdan o\'tish',
                onTap: signInOrUpNavigation,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
