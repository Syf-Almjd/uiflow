import 'package:flutter_test/flutter_test.dart';
import 'package:uiflow/uiflow.dart';

void main() {
  group('AppValidators.email', () {
    test('rejects null and empty input', () {
      expect(AppValidators.email(null), 'Email is required');
      expect(AppValidators.email(''), 'Email is required');
    });

    test('accepts a well-formed address', () {
      expect(AppValidators.email('jane.doe@example.com'), isNull);
    });

    test('rejects an address without @', () {
      expect(
        AppValidators.email('jane.example.com'),
        'Please enter a valid email address',
      );
    });
  });

  group('AppValidators.password', () {
    test('enforces minimum length first', () {
      expect(
        AppValidators.password('Ab1'),
        'Password must be at least 8 characters',
      );
    });

    test('requires uppercase, lowercase and digit by default', () {
      expect(
        AppValidators.password('abcdefg1'),
        'Password must contain at least one uppercase letter',
      );
      expect(
        AppValidators.password('ABCDEFG1'),
        'Password must contain at least one lowercase letter',
      );
      expect(
        AppValidators.password('Abcdefgh'),
        'Password must contain at least one digit',
      );
      expect(AppValidators.password('Abcdefg1'), isNull);
    });

    test('special character is optional unless requested', () {
      expect(AppValidators.password('Abcdefg1'), isNull);
      expect(
        AppValidators.password('Abcdefg1', requireSpecialChar: true),
        'Password must contain at least one special character',
      );
      expect(
        AppValidators.password('Abcdefg1!', requireSpecialChar: true),
        isNull,
      );
    });
  });

  group('AppValidators.phone', () {
    test('counts digits only, accepting 10 to 15', () {
      expect(AppValidators.phone('(555) 123-4567'), isNull);
      expect(AppValidators.phone('555-1234'), 'Please enter a valid phone number');
      expect(
        AppValidators.phone('1234567890123456'),
        'Please enter a valid phone number',
      );
    });
  });

  group('AppValidators.creditCard', () {
    test('accepts a Luhn-valid number with spaces', () {
      expect(AppValidators.creditCard('4111 1111 1111 1111'), isNull);
    });

    test('rejects a number that fails the Luhn check', () {
      expect(
        AppValidators.creditCard('4111 1111 1111 1112'),
        'Please enter a valid card number',
      );
    });

    test('rejects numbers that are too short', () {
      expect(
        AppValidators.creditCard('4111'),
        'Please enter a valid card number',
      );
    });
  });

  group('AppValidators length and field helpers', () {
    test('required trims whitespace and uses the field name', () {
      expect(
        AppValidators.required('   ', fieldName: 'Name'),
        'Name is required',
      );
      expect(AppValidators.required('x'), isNull);
    });

    test('minLength and maxLength', () {
      expect(
        AppValidators.minLength('ab', 3),
        'This field must be at least 3 characters',
      );
      expect(AppValidators.minLength('abc', 3), isNull);
      expect(AppValidators.maxLength(null, 3), isNull);
      expect(
        AppValidators.maxLength('abcd', 3),
        'This field must not exceed 3 characters',
      );
    });

    test('numeric accepts decimals and rejects text', () {
      expect(AppValidators.numeric('3.14'), isNull);
      expect(AppValidators.numeric('abc'), 'This field must be a number');
    });

    test('username allows letters, digits and underscores only', () {
      expect(AppValidators.username('saif_01'), isNull);
      expect(
        AppValidators.username('ab'),
        'Username must be between 3 and 20 characters',
      );
      expect(
        AppValidators.username('bad name'),
        'Username can only contain letters, numbers, and underscores',
      );
    });

    test('age enforces the minimum age', () {
      expect(AppValidators.age('17'), 'You must be at least 18 years old');
      expect(AppValidators.age('18'), isNull);
      expect(AppValidators.age('abc'), 'Please enter a valid age');
    });

    test('passwordMatch compares both values', () {
      expect(AppValidators.passwordMatch('a', 'b'), 'Passwords do not match');
      expect(AppValidators.passwordMatch('a', 'a'), isNull);
    });

    test('date accepts ISO dates', () {
      expect(AppValidators.date('2024-01-31'), isNull);
      expect(
        AppValidators.date('not-a-date'),
        'Please enter a valid date (YYYY-MM-DD)',
      );
    });
  });

  group('AppValidators.combine', () {
    test('returns the first failing message in order', () {
      final validator = AppValidators.combine([
        (v) => AppValidators.required(v, fieldName: 'Username'),
        (v) => AppValidators.minLength(v, 5, fieldName: 'Username'),
      ]);

      expect(validator(''), 'Username is required');
      expect(validator('abc'), 'Username must be at least 5 characters');
      expect(validator('abcdef'), isNull);
    });
  });
}
