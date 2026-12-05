import 'dart:io';
import 'package:aoc26/days/day_solver.dart';

void main(List<String> arguments) {
  final today = DateTime.now().day;
  final defaultDay = today >= 1 && today <= 12 ? today : 1;

  stdout.write('Which day should be solved? (1-12, default: $defaultDay): ');
  var dayInput = stdin.readLineSync()?.trim() ?? '';
  var selectedDay = int.tryParse(dayInput);

  while (dayInput.isNotEmpty &&
      (selectedDay == null || selectedDay < 1 || selectedDay > 12)) {
    stdout.write('Please enter an integer between 1 and 12: ');
    dayInput = stdin.readLineSync()?.trim() ?? '';
    selectedDay = int.tryParse(dayInput);
  }

  final day = dayInput.isEmpty ? defaultDay : selectedDay!;

  stdout.write('Use demo input? (y/n, default: y): ');
  var demoInput = stdin.readLineSync()?.trim().toLowerCase() ?? '';
  while (demoInput != '' && demoInput != 'y' && demoInput != 'n') {
    stdout.write('Please answer with y or n (default: y): ');
    demoInput = stdin.readLineSync()?.trim().toLowerCase() ?? '';
  }

  final useDemoInput = demoInput != 'n';
  print('Selected day: $day. Use demo input: ${useDemoInput ? 'yes' : 'no'}.');

  runDaySolver(day: day, useDemoInput: useDemoInput);
}
