import 'package:flutter_random_password/flutter_random_password.dart';
import 'package:test/test.dart';

const _alphabetLower = 'abcdefghijklmnopqrstuvwxyz';
const _alphabetUpper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
const _numeric = '1234567890';
const _symbol = '!@#\$%^&*()_+-={}|[]\\:";\'>?<,./`~';

void main() {
  group('RandomPass.generate', () {
    late RandomPass pass;

    setUp(() {
      pass = RandomPass();
    });

    test('returns a password of the requested length', () {
      for (final total in [1, 6, 12, 32]) {
        expect(pass.generate(total: total), hasLength(total));
      }
    });

    test('returns a single character when total is 1', () {
      expect(pass.generate(total: 1), hasLength(1));
    });

    test('throws ArgumentError when total is 0', () {
      expect(() => pass.generate(total: 0), throwsArgumentError);
    });

    test('throws ArgumentError when total is negative', () {
      expect(() => pass.generate(total: -1), throwsArgumentError);
      expect(() => pass.generate(total: -100), throwsArgumentError);
    });

    test('throws ArgumentError when every character set is disabled', () {
      expect(
        () => pass.generate(
          total: 8,
          hasAlphabet: false,
          hasAlphabetUpper: false,
          hasNumeric: false,
          hasSymbol: false,
        ),
        throwsArgumentError,
      );
    });

    test('uses only lowercase letters when other sets are disabled', () {
      final result = pass.generate(
        total: 50,
        hasAlphabetUpper: false,
        hasNumeric: false,
        hasSymbol: false,
      );
      expect(result.split('').every((c) => _alphabetLower.contains(c)), isTrue);
    });

    test('uses only uppercase letters when other sets are disabled', () {
      final result = pass.generate(
        total: 50,
        hasAlphabet: false,
        hasNumeric: false,
        hasSymbol: false,
      );
      expect(result.split('').every((c) => _alphabetUpper.contains(c)), isTrue);
    });

    test('uses only digits when other sets are disabled', () {
      final result = pass.generate(
        total: 50,
        hasAlphabet: false,
        hasAlphabetUpper: false,
        hasSymbol: false,
      );
      expect(result.split('').every((c) => _numeric.contains(c)), isTrue);
    });

    test('uses only symbols when other sets are disabled', () {
      final result = pass.generate(
        total: 50,
        hasAlphabet: false,
        hasAlphabetUpper: false,
        hasNumeric: false,
      );
      expect(result.split('').every((c) => _symbol.contains(c)), isTrue);
    });

    test('only draws from enabled character sets when mixed', () {
      final allowed = _alphabetLower + _numeric;
      final result = pass.generate(
        total: 100,
        hasAlphabetUpper: false,
        hasSymbol: false,
      );
      expect(result.split('').every((c) => allowed.contains(c)), isTrue);
    });

    test('generates different passwords across calls', () {
      final first = pass.generate(total: 20);
      final second = pass.generate(total: 20);
      expect(first, isNot(equals(second)));
    });

    test('all default flags enabled uses the full character set', () {
      final allowed = _alphabetLower + _alphabetUpper + _numeric + _symbol;
      final result = pass.generate(total: 200);
      expect(result.split('').every((c) => allowed.contains(c)), isTrue);
    });

    group('statistical coverage (large sample)', () {
      // With a 500-character sample, the probability that any enabled set
      // never gets picked is astronomically small if selection is working
      // correctly, so these tests catch bugs where a set is silently
      // unreachable (e.g. an indexing regression).
      const sampleSize = 500;

      test('draws from every set when all flags are enabled', () {
        final result = pass.generate(total: sampleSize);
        expect(result.split('').any((c) => _alphabetLower.contains(c)), isTrue);
        expect(result.split('').any((c) => _alphabetUpper.contains(c)), isTrue);
        expect(result.split('').any((c) => _numeric.contains(c)), isTrue);
        expect(result.split('').any((c) => _symbol.contains(c)), isTrue);
      });

      test('draws from both enabled sets when two flags are disabled', () {
        final result = pass.generate(
          total: sampleSize,
          hasAlphabetUpper: false,
          hasSymbol: false,
        );
        expect(result.split('').any((c) => _alphabetLower.contains(c)), isTrue);
        expect(result.split('').any((c) => _numeric.contains(c)), isTrue);
      });
    });
  });

  group('RandomPass.generatePin', () {
    late RandomPass pass;

    setUp(() {
      pass = RandomPass();
    });

    test('returns a PIN of the requested length', () {
      for (final total in [1, 4, 6, 12, 100]) {
        expect(pass.generatePin(total: total), hasLength(total));
      }
    });

    test('returns a single digit when total is 1', () {
      expect(pass.generatePin(total: 1), hasLength(1));
    });

    test('throws ArgumentError when total is 0', () {
      expect(() => pass.generatePin(total: 0), throwsArgumentError);
    });

    test('throws ArgumentError when total is negative', () {
      expect(() => pass.generatePin(total: -1), throwsArgumentError);
      expect(() => pass.generatePin(total: -100), throwsArgumentError);
    });

    test('only contains digits', () {
      final result = pass.generatePin(total: 200);
      expect(result.split('').every((c) => _numeric.contains(c)), isTrue);
    });

    test('generates different PINs across calls', () {
      final first = pass.generatePin(total: 20);
      final second = pass.generatePin(total: 20);
      expect(first, isNot(equals(second)));
    });
  });
}
