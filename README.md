A lightweight, dependency-free Dart package for generating random passwords made up of lowercase letters, uppercase letters, numbers, and symbols.

## Features

- Generates a random password of any requested length.
- Mixes up to four character sets — lowercase, uppercase, numbers, symbols — chosen randomly per character.
- Each character set can be individually enabled or disabled.
- Zero external dependencies (uses only `dart:math`).
- Simple, single-method API.

## Getting started

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_random_password:
    path: ../flutter_random_password # or the pub.dev version once published
```

Then import it:

```dart
import 'package:flutter_random_password/flutter_random_password.dart';
```

## Usage

```dart
import 'package:flutter_random_password/flutter_random_password.dart';

void main() {
  final pass = RandomPass();

  // Generate a 12-character random password using all character sets.
  final password = pass.generate(total: 12);
  print(password); // e.g. "aB3!kZ9$mQ2#"

  // Generate a numeric-only 6-digit PIN.
  final pin = pass.generate(
    total: 6,
    hasAlphabet: false,
    hasAlphabetUpper: false,
    hasSymbol: false,
  );
  print(pin); // e.g. "482913"
}
```

See `example/flutter_random_password_example.dart` for a runnable example that
generates 100 passwords of varying length (6–17 characters).

### API

`RandomPass` implements `FlutterRandomPasswordBase`:

```dart
abstract class FlutterRandomPasswordBase {
  String generate({
    required int total,
    bool hasAlphabet,
    bool hasNumeric,
    bool hasAlphabetUpper,
    bool hasSymbol,
  });
}
```

`generate(...)` returns a random password exactly `total` characters long,
built from the enabled character sets:

| Parameter          | Default | Character set        |
|---------------------|---------|-----------------------|
| `total`             | —       | Password length (required) |
| `hasAlphabet`       | `true`  | Lowercase `a-z`        |
| `hasAlphabetUpper`  | `true`  | Uppercase `A-Z`         |
| `hasNumeric`        | `true`  | Digits `0-9`            |
| `hasSymbol`         | `true`  | Symbols `!@#$%^&*()_+-={}|[]\:";'>?<,./`~` |

Throws an `ArgumentError` if:
- `total` is `0` or negative, or
- every `has*` flag is `false` (no character set left to draw from).

## Additional information

- Package name is historical (`flutter_random_password`) but the package
  itself has no Flutter dependency — it works in any pure Dart project.
- Character composition per generated character is random and independent,
  so a password is not guaranteed to contain at least one character from
  every set (e.g. a short password could end up all digits by chance).
- Contributions and issues are welcome via the project repository.
