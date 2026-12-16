import 'dart:io';

import 'day_solver.dart';

class Day04 extends DaySolver {
  static const int _day = 4;

  /// red (r), orange (o), yellow (y), green (g), blue (b), and violet (v).
  //static const List<String> _colors = ['r', 'o', 'y', 'g', 'b', 'v'];

  late final List<String> _inputLines;

  @override
  int get day => Day04._day;

  /// Creates a new instance with the given input and inits other members
  Day04({required super.input, required super.useDemoInput}) {
    _inputLines = input.split('\n').where((line) => line.isNotEmpty).toList();
  }

  /// DemoPrint
  void _dp(String line) {
    if (useDemoInput) {
      print(line);
    }
  }

  @override
  int solvePart1() {
    int sum = 0;
    for (String line in _inputLines) {
      _dp('');
      _dp('Checking >> $line <<');
      sum += findMinimalTemplateLength(line);
    }
    return sum;
  }

  int findMinimalTemplateLength(String barcodeAsString) {
    List<String> barcode = barcodeAsString.split('');

    templateLengthLoop:
    for (
      int templateLength = 1;
      templateLength <= barcode.length;
      templateLength++
    ) {
      // Check if there is a way to print this barcode with the given template length
      _dp('  is there a template with length $templateLength?');
      // int is the templateIdx, String is the color that is fixed at that templateIdx
      Map<int, String> fixedColors = {};

      // Now checking the whole barcode, character by character
      for (int idx = 0; idx < barcode.length; idx++) {
        String currentColor = barcode[idx];

        if (currentColor == '?') {
          continue;
        }

        int templateIdx = idx % templateLength;
        if (fixedColors.containsKey(templateIdx)) {
          if (fixedColors[templateIdx] == currentColor) {
            continue;
          } else {
            _dp(
              '  - can\'t print with a template of $templateLength, as on index $templateIdx I would need the colors $currentColor and ${fixedColors[templateIdx]}',
            );
            continue templateLengthLoop;
          }
        } else {
          // register the new fixed color for this templateIndex
          fixedColors[templateIdx] = currentColor;
        }
      }
      // We successfully looped through the whole barcode -> this template works
      _dp(
        '  FOUND template of $templateLength works with these fixed colors: $fixedColors',
      );
      return templateLength;
    }
    // When we reached here we did not find any solution. This is not possible
    _dp('ERROR: Only reachable in theory');
    exit(-1);
  }

  @override
  int solvePart2() {
    String longBarcode = '';
    for (String line in _inputLines) {
      longBarcode += line.trim();
    }
    return findMinimalTemplateLength(longBarcode.trim());
  }
}
