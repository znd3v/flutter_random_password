import 'dart:math';

/// Base contract for password generator implementations.
abstract class FlutterRandomPasswordBase {
  /// Generates a random password of length [total].
  ///
  /// The `has*` flags control which character sets are eligible for use;
  /// at least one must be `true`.
  String generate({
    required int total,
    bool hasAlphabet,
    bool hasNumeric,
    bool hasAlphabetUpper,
    bool hasSymbol,
  });

  /// Generates a random numeric PIN of length [total].
  ///
  /// [total] must be at least `1`; there is no upper bound.
  String generatePin({required int total});
}

/// Generates a random password by uniformly picking characters from
/// up to four character sets: lowercase letters, uppercase letters,
/// numbers, and symbols. Each set can be individually enabled or
/// disabled.
class RandomPass extends FlutterRandomPasswordBase {
  String get _alphabet => "abcdefghijklmnopqrstuvwxyz";
  String get _alphabetUpperCase => _alphabet.toUpperCase();
  String get _number => "1234567890";
  String get _symbol => "!@#\$%^&*()_+-={}|[]\\:\";'>?<,./`~";

  /// Returns a random password [total] characters long.
  ///
  /// Each character is drawn from one of the enabled character sets
  /// (lowercase, uppercase, numbers, symbols), chosen at random for
  /// every position, so the result is not guaranteed to contain a
  /// character from every enabled set.
  ///
  /// - [hasAlphabet]: include lowercase letters (`a-z`). Default `true`.
  /// - [hasAlphabetUpper]: include uppercase letters (`A-Z`). Default `true`.
  /// - [hasNumeric]: include digits (`0-9`). Default `true`.
  /// - [hasSymbol]: include symbols (e.g. `!@#$%^&*`). Default `true`.
  ///
  /// Throws an [ArgumentError] if [total] is less than or equal to `0`,
  /// or if every character set flag is `false`.
  @override
  String generate({
    required int total,
    bool hasAlphabet = true,
    bool hasNumeric = true,
    bool hasAlphabetUpper = true,
    bool hasSymbol = true,
  }) {
    if (total <= 0) {
      throw ArgumentError("Total generate password to lower than 0 : $total");
    }

    if ([
      hasAlphabet,
      hasNumeric,
      hasAlphabetUpper,
      hasSymbol,
    ].every((k) => k == false)) {
      throw ArgumentError(
        "Invalid argument : generator must be have a character",
      );
    }

    final rand = Random();
    final passCharacter = [
      if (hasAlphabet) _alphabet,
      if (hasAlphabetUpper) _alphabetUpperCase,
      if (hasNumeric) _number,
      if (hasSymbol) _symbol,
    ];
    final char = [];

    while (char.length < total) {
      final getChar = passCharacter[rand.nextInt(passCharacter.length)];
      final getInt = rand.nextInt(getChar.length);
      char.add(getChar[getInt]);
    }
    return char.join();
  }

  /// Returns a random numeric PIN [total] digits long.
  ///
  /// - [total]: PIN length. Must be at least `1`; there is no upper bound,
  ///   so any custom length can be requested.
  ///
  /// Throws an [ArgumentError] if [total] is less than `1`.
  @override
  String generatePin({required int total}) {
    if (total < 1) {
      throw ArgumentError("Total generate pin to lower than 1 : $total");
    }

    final rand = Random();
    final digit = [];

    while (digit.length < total) {
      digit.add(_number[rand.nextInt(_number.length)]);
    }
    return digit.join();
  }
}
