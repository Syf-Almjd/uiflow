import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uiflow/uiflow.dart';

void main() {
  group('StringExtensions', () {
    test('capitalize and capitalizeWords', () {
      expect('hello world'.capitalize(), 'Hello world');
      expect('hello world'.capitalizeWords(), 'Hello World');
      expect(''.capitalize(), '');
    });

    test('truncate appends the ellipsis only when needed', () {
      expect('short'.truncate(10), 'short');
      expect('abcdefghijkl'.truncate(5), 'abcde...');
    });

    test('toSlug produces a URL-friendly string', () {
      expect('Hello, World! Flutter_Dart'.toSlug(), 'hello-world-flutter-dart');
    });

    test('maskEmail and maskPhone', () {
      expect('john@example.com'.maskEmail(), 'j***@example.com');
      expect('not-an-email'.maskEmail(), 'not-an-email');
      expect('555-123-4567'.maskPhone(), '******4567');
    });

    test('validation getters', () {
      expect('test@example.com'.isValidEmail, isTrue);
      expect('nope'.isValidEmail, isFalse);
      expect('12.5'.isNumeric, isTrue);
      expect('abc'.isAlphabetic, isTrue);
      expect('abc1'.isAlphanumeric, isTrue);
    });

    test('wordCount, fileExtension and removeWhitespace', () {
      expect('  one two   three '.wordCount, 3);
      expect('archive.tar.gz'.fileExtension, 'gz');
      expect('README'.fileExtension, isNull);
      expect(' a b\tc '.removeWhitespace(), 'abc');
    });

    test('toColor parses hex strings and returns null on bad input', () {
      expect('#FF0000'.toColor(), const Color(0xFFFF0000));
      expect('zzz'.toColor(), isNull);
    });
  });

  group('DateTimeExtensions', () {
    test('formattedDate and formattedTime', () {
      final date = DateTime(2024, 1, 1, 15, 45);
      expect(date.formattedDate, 'Jan 1, 2024');
      expect(date.formattedTime, '3:45 PM');
      expect(DateTime(2024, 1, 1, 0, 5).formattedTime, '12:05 AM');
      expect(date.formattedDateTime, 'Jan 1, 2024 at 3:45 PM');
    });

    test('startOfDay and endOfDay', () {
      final date = DateTime(2024, 5, 10, 13, 30);
      expect(date.startOfDay, DateTime(2024, 5, 10));
      expect(date.endOfDay, DateTime(2024, 5, 10, 23, 59, 59));
    });

    test('relative day helpers', () {
      final now = DateTime.now();
      expect(now.isToday, isTrue);
      expect(now.subtractDays(1).isYesterday, isTrue);
      expect(now.addDays(1).isTomorrow, isTrue);
      expect(now.subtract(const Duration(hours: 2)).timeAgo, '2 hours ago');
    });
  });

  group('ListExtensions', () {
    test('getOrNull is bounds-safe', () {
      expect([1, 2, 3].getOrNull(1), 2);
      expect([1, 2, 3].getOrNull(5), isNull);
      expect([1, 2, 3].getOrNull(-1), isNull);
    });

    test('chunk splits into fixed-size groups', () {
      expect([1, 2, 3, 4, 5].chunk(2), [
        [1, 2],
        [3, 4],
        [5],
      ]);
    });

    test('unique removes duplicates while preserving order', () {
      expect([3, 1, 3, 2, 1].unique, [3, 1, 2]);
    });

    test('shuffled returns a new list with the same elements', () {
      final original = [1, 2, 3, 4];
      final result = original.shuffled();
      expect(identical(result, original), isFalse);
      expect(result..sort(), [1, 2, 3, 4]);
    });
  });

  group('Number extensions', () {
    test('int.ordinal', () {
      expect(1.ordinal, '1st');
      expect(2.ordinal, '2nd');
      expect(3.ordinal, '3rd');
      expect(4.ordinal, '4th');
      expect(11.ordinal, '11th');
      expect(12.ordinal, '12th');
      expect(13.ordinal, '13th');
      expect(22.ordinal, '22nd');
    });

    test('toCurrency adds thousand separators', () {
      expect(1234567.toCurrency(), '\$1,234,567');
      expect(1234.5.toCurrency(), '\$1,234.50');
      expect(99.0.toCurrency(symbol: '€', decimals: 0), '€99');
    });

    test('dateMonthName maps 1-12 and returns empty otherwise', () {
      expect(1.dateMonthName, 'January');
      expect(12.dateMonthName, 'December');
      expect(13.dateMonthName, '');
    });
  });
}
