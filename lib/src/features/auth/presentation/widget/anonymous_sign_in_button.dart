import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/appAssets/icons/app_icons.dart';
import '../../../../core/theme/app_color_scheme.dart';

class AnonymousSignInButton extends StatefulWidget {
  const AnonymousSignInButton({
    super.key,
    required this.onTap,
    this.tooltip = 'Mehmon sifatida kirish',
    this.size = 52,
  });

  final Future<void> Function()? onTap;
  final String tooltip;
  final double size;

  @override
  State<AnonymousSignInButton> createState() => _AnonymousSignInButtonState();
}

class _AnonymousSignInButtonState extends State<AnonymousSignInButton> {
  bool _isLoading = false;
  bool _isPressed = false;

  Future<void> _handleTap() async {
    final onTap = widget.onTap;
    if (onTap == null || _isLoading) return;

    HapticFeedback.lightImpact();
    setState(() {
      _isLoading = true;
      _isPressed = true;
    });

    try {
      await onTap();
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isPressed = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isActive = _isLoading || _isPressed;

    return Tooltip(
      message: widget.tooltip,
      child: AnimatedScale(
        scale: _isPressed ? 0.92 : 1,
        duration: const Duration(milliseconds: 120),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: isActive ? colors.primaryLight : colors.surface,
            border: Border.all(
              color: isActive ? colors.primary : colors.border,
              width: isActive ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: colors.primary.withValues(alpha: 0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _isLoading ? null : _handleTap,
              onHighlightChanged: (pressed) {
                if (_isLoading) return;
                setState(() => _isPressed = pressed);
              },
              borderRadius: BorderRadius.circular(12),
              splashColor: colors.primary.withValues(alpha: 0.2),
              highlightColor: colors.primary.withValues(alpha: 0.1),
              child: Center(
                child: _isLoading
                    ? SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colors.primary,
                        ),
                      )
                    : SvgPicture.asset(
                        AppIcons.profile,
                        width: 26,
                        height: 26,
                        colorFilter: ColorFilter.mode(
                          isActive ? colors.primary : colors.textPrimary,
                          BlendMode.srcIn,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
