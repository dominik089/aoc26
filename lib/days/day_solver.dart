import 'day_01.dart';
import 'day_02.dart';
import 'day_03.dart';
import 'day_04.dart';
import 'day_05.dart';
import 'day_06.dart';
import '../util/aoc_file_reader.dart';

abstract class DaySolver {
  DaySolver({required this.input, required this.useDemoInput});

  final String input;
  final bool useDemoInput;

  int get day;

  int solvePart1();
  int solvePart2();
}

void runDaySolver({required int day, required bool useDemoInput}) {
  final input = AocFileReader.readInput(day: day, useDemoInput: useDemoInput);

  final DaySolver solver = switch (day) {
    1 => Day01(input: input, useDemoInput: useDemoInput),
    2 => Day02(input: input, useDemoInput: useDemoInput),
    3 => Day03(input: input, useDemoInput: useDemoInput),
    4 => Day04(input: input, useDemoInput: useDemoInput),
    5 => Day05(input: input, useDemoInput: useDemoInput),
    6 => Day06(input: input, useDemoInput: useDemoInput),
    _ => throw UnsupportedError('No solver is registered for day $day.'),
  };

  print('Day $day, part 1: ${solver.solvePart1()}');
  print('Day $day, part 2: ${solver.solvePart2()}');
}
