import 'package:test/test.dart';
import 'package:aoc26/days/day_05.dart';

void main() {
  group('Button tests', () {
    test('NumberButton', () {
      final button = NumberButton(label: '3', number: 3);
      expect(button.press(0), 3);
      expect(button.press(12), 123);
    });

    test('OctButton)', () {
      final button = OctButton(label: 'oct');
      expect(button.press(123), 173);
    });

    test('MultiplyButton', () {
      final button = MultiplyButton(label: 'x2', factor: 2);
      expect(button.press(3), 6);
    });
  });
}
