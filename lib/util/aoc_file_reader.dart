// ignore_for_file: slash_for_doc_comments

import 'dart:io';

/// This class provides utility methods for reading input files for
/// Advent of Code challenges.
class AocFileReader {
  /// Reads a list of integers from the input file for the given day.
  /// The input file is expected to have one integer per line.
  static List<int> readIntList({required int day, bool useDemoInput = true}) {
    return _inputFile(day: day, useDemoInput: useDemoInput)
        .readAsLinesSync()
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .map(int.parse)
        .toList();
  }

  /// Reads an input file and puts every line in a single String.
  /// Example input file:
  ///   abc
  ///   def
  ///   ghi
  /// -> will end up as ["abc", "def", "ghi"]
  static List<String> readInputAsStringList({
    required int day,
    bool useDemoInput = true,
  }) {
    String input = readInput(day: day, useDemoInput: useDemoInput).trim();
    return input
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
  }

  /// Reads an input file and puts every line in a single String.
  /// Example input file:
  ///   abc
  ///   def
  ///   ghi
  /// -> will end up as [["a", "b", "c"], ["d", "e", "f"], ["g", "h", "i"]]
  static List<List<String>> readInputAsCharacterListList({
    required int day,
    bool useDemoInput = true,
  }) {
    List<String> input = readInputAsStringList(
      day: day,
      useDemoInput: useDemoInput,
    );
    List<List<String>> retVal = [];
    for (String line in input) {
      List<String> lineAsList = line.split('');
      retVal.add(lineAsList);
    }
    return retVal;
  }

  static String readInput({required int day, bool useDemoInput = true}) {
    return _inputFile(day: day, useDemoInput: useDemoInput).readAsStringSync();
  }

  static File _inputFile({required int day, required bool useDemoInput}) {
    final fileName =
        './inputs/${day.toString().padLeft(2, '0')}${useDemoInput ? '-demo' : '-input'}.txt';
    return File(fileName);
  }
}
