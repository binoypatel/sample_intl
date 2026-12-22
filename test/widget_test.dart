// Tests for your app, run with `dn test`. They run on this computer, without a
// device. This one tests plain Dart code. To test a screen (tap it, type into
// it, check what it shows), import package:dartnative/testing.dart too:
// https://dartnative.com/docs/guides/testing

import 'package:test/test.dart';

void main() {
  test('greeting', () {
    expect('dn'.toUpperCase(), 'DN');
  });
}
