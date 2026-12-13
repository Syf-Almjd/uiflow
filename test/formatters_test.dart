import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uiflow/uiflow.dart';

/// Runs [formatter] as if the user typed [input] into an empty field.
String format(TextInputFormatter formatter, String input) {
  return formatter
      .formatEditUpdate(
        TextEditingValue.empty,
        TextEditingValue(
          text: input,
          selection: TextSelection.collapsed(offset: input.length),
        ),
      )
      .text;
}

void main() {
  group('AppFormatters', () {
    test('phone formats ten digits as (XXX) XXX-XXXX', () {
      expect(format(AppFormatters.phone(), '5551234567'), '(555) 123-4567');
    });

    test('phone strips non-digits and handles partial input', () {
      expect(format(AppFormatters.phone(), '55'), '(55');
      expect(format(AppFormatters.phone(), 'abc'), '');
    });

    test('creditCard groups digits in blocks of four', () {
      expect(
        format(AppFormatters.creditCard(), '4111111111111111'),
        '4111 1111 1111 1111',
      );
      expect(format(AppFormatters.creditCard(), '41111'), '4111 1');
    });

    test('date formats as DD/MM/YYYY and caps at 8 digits', () {
      expect(format(AppFormatters.date(), '25122024'), '25/12/2024');
      expect(format(AppFormatters.date(), '2512202499'), '25/12/2024');
    });

    test('expiryDate formats as MM/YY', () {
      expect(format(AppFormatters.expiryDate(), '1226'), '12/26');
    });

    test('ssn formats as XXX-XX-XXXX', () {
      expect(format(AppFormatters.ssn(), '123456789'), '123-45-6789');
    });

    test('case formatters', () {
      expect(format(AppFormatters.uppercase(), 'abc'), 'ABC');
      expect(format(AppFormatters.lowercase(), 'ABC'), 'abc');
      expect(
        format(AppFormatters.capitalize(), 'hello wORLD'),
        'Hello World',
      );
    });

    test('filtering formatters', () {
      expect(format(AppFormatters.digitsOnly(), 'a1b2c3'), '123');
      expect(format(AppFormatters.lettersOnly(), 'a1 b2'), 'a b');
      expect(format(AppFormatters.alphanumeric(), 'a-1_b'), 'a1b');
    });
  });
}
