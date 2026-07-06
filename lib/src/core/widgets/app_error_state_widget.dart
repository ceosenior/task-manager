import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../constants/appAssets/lotties/app_lotties.dart';
import '../theme/app_color_scheme.dart';
import 'app_button.dart';

class AppErrorStateWidget extends StatelessWidget {
  const AppErrorStateWidget({
    super.key,
    this.message,
    this.onRetry,
  });

  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              AppLotties.error,
              height: 200,
              repeat: true,
            ),
            const SizedBox(height: 16),
            Text(
              message ?? 'Xatolik yuz berdi',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: colors.textPrimary,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              AppButton(
                onPressed: onRetry,
                text: 'Qayta urinish',
              ),
            ],
          ],
        ),
      ),
    );
  }
}
