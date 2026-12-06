import 'day_solver.dart';

class Day05 extends DaySolver {
  static const int _day = 5;

  @override
  int get day => Day05._day;

  /// Creates a new instance with the given input and inits other members
  Day05({required super.input, required super.useDemoInput});

  List<Button> _parseButtons() {
    final buttonLabels = input.trim().split(' ');
    List<Button> buttons = [DoNothingButton(label: 'do_nothing')];
    for (String label in buttonLabels) {
      if (label.length < 2 || !label.startsWith('[') || !label.endsWith(']')) {
        throw FormatException('Invalid button label: $label');
      } else {
        buttons.add(Button.fromLabel(label.substring(1, label.length - 1)));
      }
    }
    return buttons;
  }

  @override
  int solvePart1() {
    final buttons = _parseButtons();

    Set<int> seenNumbers = {0};

    for (int i = 0; i < 3; i++) {
      Set<int> newNumbers = {};
      for (Button button in buttons) {
        for (int number in seenNumbers) {
          int newNumber = button.press(number);
          newNumbers.add(newNumber);
        }
      }
      seenNumbers = seenNumbers.union(newNumbers);
    }

    int sum = 0;
    for (int number in seenNumbers) {
      sum += number;
    }
    return sum;
  }

  @override
  int solvePart2() {
    final buttons = _parseButtons();

    Set<int> seenNumbers = {0};
    bool foundNewNumbers = true;

    while (foundNewNumbers) {
      Set<int> newNumbers = {};
      for (Button button in buttons) {
        for (int number in seenNumbers) {
          int newNumber = button.press(number);
          if (newNumber <= 9999) {
            newNumbers.add(newNumber);
          }
        }
      }
      Set<int> combinedSeenNumbers = seenNumbers.union(newNumbers);
      foundNewNumbers = (combinedSeenNumbers.length > seenNumbers.length);
      seenNumbers = combinedSeenNumbers;
    }

    int sum = 0;
    for (int number in seenNumbers) {
      sum += number;
    }
    return sum;
  }
}

abstract class Button {
  Button({required this.label});

  /// The label of the button, e.g. '3', 'oct', ...
  final String label;

  /// returns the new number after pressing this button,
  ///  given the current number
  int press(int currentNumber);

  @override
  String toString() => '[$label]';

  static Button fromLabel(String label) {
    if (label.isEmpty) {
      throw Exception('Button label cannot be empty');
    } else if (label.length == 1 &&
        int.tryParse(label) != null &&
        int.parse(label) >= 0 &&
        int.parse(label) <= 9) {
      return NumberButton(label: label, number: int.parse(label));
    } else if (label.startsWith('*')) {
      int factor = int.parse(label.substring(1));
      return MultiplyButton(label: label, factor: factor);
    } else if (label.startsWith('/')) {
      int divisor = int.parse(label.substring(1));
      return DivideButton(label: label, divisor: divisor);
    } else if (label.contains('->')) {
      List<String> parts = label.split('->');
      if (parts.length != 2) {
        throw Exception('Invalid replace button label: $label');
      }
      String oldChar = parts[0];
      String newChar = parts[1];
      return ReplaceButton(label: label, oldChar: oldChar, newChar: newChar);
    } else if (label == 'oct') {
      return OctButton(label: label);
    } else if (label == 'bksp') {
      return BkspButton(label: label);
    } else {
      throw Exception('Unknown button label: $label');
    }
  }
}

class DoNothingButton extends Button {
  DoNothingButton({required super.label});

  @override
  int press(int currentNumber) {
    return currentNumber;
  }
}

class NumberButton extends Button {
  NumberButton({required super.label, required this.number});

  final int number;

  @override
  int press(int currentNumber) {
    if (currentNumber == 0) {
      return number;
    } else {
      return 10 * currentNumber + number;
    }
  }
}

class MultiplyButton extends Button {
  MultiplyButton({required super.label, required this.factor});

  final int factor;

  @override
  int press(int currentNumber) {
    return currentNumber * factor;
  }
}

class DivideButton extends Button {
  DivideButton({required super.label, required this.divisor});

  final int divisor;

  @override
  int press(int currentNumber) {
    return currentNumber ~/ divisor;
  }
}

class ReplaceButton extends Button {
  ReplaceButton({
    required super.label,
    required this.oldChar,
    required this.newChar,
  });

  final String oldChar;
  final String newChar;

  @override
  int press(int currentNumber) {
    String valueString = currentNumber.toString();
    List<String> before = valueString.split('');
    List<String> after = [];
    for (String char in before) {
      if (char == oldChar) {
        after.add(newChar);
      } else {
        after.add(char);
      }
    }
    String afterString = after.join('');
    return int.parse(afterString);
  }
}

class OctButton extends Button {
  OctButton({required super.label});

  @override
  int press(int currentNumber) {
    String octalString = currentNumber.toRadixString(8);
    int octalValue = int.parse(octalString);
    return octalValue;
  }
}

class BkspButton extends Button {
  BkspButton({required super.label});

  @override
  int press(int currentNumber) {
    String valueString = currentNumber.toString();
    if (valueString.length <= 1) {
      return 0;
    } else {
      String newValueString = valueString.substring(0, valueString.length - 1);
      return int.parse(newValueString);
    }
  }
}
