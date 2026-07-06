import 'package:flutter/material.dart';

@immutable
class AppColorScheme extends ThemeExtension<AppColorScheme> {
  const AppColorScheme({
    required this.background,
    required this.surface,
    required this.primary,
    required this.primaryLight,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.border,
    required this.todoColumn,
    required this.inProgressColumn,
    required this.doneColumn,
    required this.todoAccent,
    required this.inProgressAccent,
    required this.doneAccent,
    required this.error,
    required this.cardShadow,
    required this.onPrimary,
    required this.bottomBarShadow,
  });

  final Color background;
  final Color surface;
  final Color primary;
  final Color primaryLight;
  final Color textPrimary;
  final Color textSecondary;
  final Color textHint;
  final Color border;
  final Color todoColumn;
  final Color inProgressColumn;
  final Color doneColumn;
  final Color todoAccent;
  final Color inProgressAccent;
  final Color doneAccent;
  final Color error;
  final Color cardShadow;
  final Color onPrimary;
  final Color bottomBarShadow;

  static const light = AppColorScheme(
    background: Color(0xFFF5F7FA),
    surface: Color(0xFFFFFFFF),
    primary: Color(0xFF2563EB),
    primaryLight: Color(0xFFDBEAFE),
    textPrimary: Color(0xFF1E293B),
    textSecondary: Color(0xFF64748B),
    textHint: Color(0xFF94A3B8),
    border: Color(0xFFE2E8F0),
    todoColumn: Color(0xFFFEF3C7),
    inProgressColumn: Color(0xFFDBEAFE),
    doneColumn: Color(0xFFD1FAE5),
    todoAccent: Color(0xFFF59E0B),
    inProgressAccent: Color(0xFF2563EB),
    doneAccent: Color(0xFF10B981),
    error: Color(0xFFEF4444),
    cardShadow: Color(0x1A000000),
    onPrimary: Color(0xFFFFFFFF),
    bottomBarShadow: Color(0x1A000000),
  );

  static const dark = AppColorScheme(
    background: Color(0xFF0B1220),
    surface: Color(0xFF151D2E),
    primary: Color(0xFF3B82F6),
    primaryLight: Color(0xFF1E3A5F),
    textPrimary: Color(0xFFF1F5F9),
    textSecondary: Color(0xFF94A3B8),
    textHint: Color(0xFF64748B),
    border: Color(0xFF2D3748),
    todoColumn: Color(0xFF3D3012),
    inProgressColumn: Color(0xFF1E3A5F),
    doneColumn: Color(0xFF064E3B),
    todoAccent: Color(0xFFFBBF24),
    inProgressAccent: Color(0xFF60A5FA),
    doneAccent: Color(0xFF34D399),
    error: Color(0xFFF87171),
    cardShadow: Color(0x40000000),
    onPrimary: Color(0xFFFFFFFF),
    bottomBarShadow: Color(0x66000000),
  );

  @override
  AppColorScheme copyWith({
    Color? background,
    Color? surface,
    Color? primary,
    Color? primaryLight,
    Color? textPrimary,
    Color? textSecondary,
    Color? textHint,
    Color? border,
    Color? todoColumn,
    Color? inProgressColumn,
    Color? doneColumn,
    Color? todoAccent,
    Color? inProgressAccent,
    Color? doneAccent,
    Color? error,
    Color? cardShadow,
    Color? onPrimary,
    Color? bottomBarShadow,
  }) {
    return AppColorScheme(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      primary: primary ?? this.primary,
      primaryLight: primaryLight ?? this.primaryLight,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textHint: textHint ?? this.textHint,
      border: border ?? this.border,
      todoColumn: todoColumn ?? this.todoColumn,
      inProgressColumn: inProgressColumn ?? this.inProgressColumn,
      doneColumn: doneColumn ?? this.doneColumn,
      todoAccent: todoAccent ?? this.todoAccent,
      inProgressAccent: inProgressAccent ?? this.inProgressAccent,
      doneAccent: doneAccent ?? this.doneAccent,
      error: error ?? this.error,
      cardShadow: cardShadow ?? this.cardShadow,
      onPrimary: onPrimary ?? this.onPrimary,
      bottomBarShadow: bottomBarShadow ?? this.bottomBarShadow,
    );
  }

  @override
  AppColorScheme lerp(ThemeExtension<AppColorScheme>? other, double t) {
    if (other is! AppColorScheme) return this;
    return AppColorScheme(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      border: Color.lerp(border, other.border, t)!,
      todoColumn: Color.lerp(todoColumn, other.todoColumn, t)!,
      inProgressColumn: Color.lerp(inProgressColumn, other.inProgressColumn, t)!,
      doneColumn: Color.lerp(doneColumn, other.doneColumn, t)!,
      todoAccent: Color.lerp(todoAccent, other.todoAccent, t)!,
      inProgressAccent: Color.lerp(inProgressAccent, other.inProgressAccent, t)!,
      doneAccent: Color.lerp(doneAccent, other.doneAccent, t)!,
      error: Color.lerp(error, other.error, t)!,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      bottomBarShadow: Color.lerp(bottomBarShadow, other.bottomBarShadow, t)!,
    );
  }
}

extension AppColorSchemeContext on BuildContext {
  AppColorScheme get appColors =>
      Theme.of(this).extension<AppColorScheme>() ?? AppColorScheme.light;
}
