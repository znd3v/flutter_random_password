import 'dart:math';

import 'package:flutter_random_password/flutter_random_password.dart';

void main() {
  var pass = RandomPass();
  for (var i = 0; i < 100; i++) {
    final math = 6 + Random().nextInt(12);
    print("Pass ${i + 1} : $math");
    print(
      pass.generate(
        total: math,
        hasAlphabet: true,
        hasAlphabetUpper: true,
        hasNumeric: true,
        hasSymbol: true,
      ),
    );
  }
}
