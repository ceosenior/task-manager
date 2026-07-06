import 'package:flutter_test/flutter_test.dart';
import 'package:task_app/src/core/utils/form_validators.dart';

void main() {
  group('FormValidators.email', () {
    test('returns error for empty input', () {
      expect(FormValidators.email(''), isNotNull);
      expect(FormValidators.email(null), isNotNull);
    });

    test('returns error for invalid email', () {
      expect(FormValidators.email('invalid'), isNotNull);
    });

    test('returns null for valid email', () {
      expect(FormValidators.email('user@example.com'), isNull);
    });
  });

  group('FormValidators.password', () {
    test('returns error for short password', () {
      expect(FormValidators.password('Ab1!'), isNotNull);
    });

    test('returns error without uppercase', () {
      expect(FormValidators.password('password1!'), isNotNull);
    });

    test('returns error without special character', () {
      expect(FormValidators.password('Password1'), isNotNull);
    });

    test('returns null for valid password', () {
      expect(FormValidators.password('Password1!'), isNull);
    });
  });

  group('FormValidators.requiredName', () {
    test('returns error for empty name', () {
      expect(FormValidators.requiredName(''), isNotNull);
    });

    test('returns null for non-empty name', () {
      expect(FormValidators.requiredName('Ali'), isNull);
    });
  });

  group('FormValidators.requiredTaskTitle', () {
    test('returns error for empty title', () {
      expect(FormValidators.requiredTaskTitle('  '), isNotNull);
    });

    test('returns null for non-empty title', () {
      expect(FormValidators.requiredTaskTitle('Vazifa'), isNull);
    });
  });
}
