class FormValidators {
  FormValidators._();

  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final _uppercaseRegex = RegExp(r'[A-Z]');
  static final _specialCharRegex = RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=\[\]\\;/`~]');

  static String? email(String? value) {
    final input = value?.trim() ?? '';
    if (input.isEmpty) {
      return 'Email kiriting';
    }
    if (!_emailRegex.hasMatch(input)) {
      return "To'g'ri email kiriting";
    }
    return null;
  }

  static String? password(String? value) {
    final input = value ?? '';
    if (input.isEmpty) {
      return 'Parol kiriting';
    }
    if (input.length < 8) {
      return "Parol kamida 8 belgidan iborat bo'lishi kerak";
    }
    if (!_uppercaseRegex.hasMatch(input)) {
      return "Parol kamida bitta katta harf bo'lishi kerak";
    }
    if (!_specialCharRegex.hasMatch(input)) {
      return "Parol kamida bitta maxsus belgi bo'lishi kerak";
    }
    return null;
  }

  static String? requiredName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ismingizni kiriting';
    }
    return null;
  }

  static String? requiredTaskTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vazifa nomi majburiy';
    }
    return null;
  }
}
