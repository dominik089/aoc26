import 'day_solver.dart';
import '../util/aoc_file_reader.dart';

class Day01 extends DaySolver {
  static const int _day = 1;
  late List<int> containerIdList;

  /// Map of (ContainerID, Counter)
  Map<int, int> containerIdMap = {};

  List<({int id, int counter})> sortedContainerIds = [];

  /// Creates a new instance with the given input and inits other members
  Day01({required super.input, required super.useDemoInput}) {
    containerIdList = AocFileReader.readIntList(
      day: Day01._day,
      useDemoInput: useDemoInput,
    );
  }

  @override
  int get day => Day01._day;

  /// Parses the input into a list of integers

  @override
  int solvePart1() {
    for (var id in containerIdList) {
      containerIdMap[id] = (containerIdMap[id] ?? 0) + 1;
    }

    sortedContainerIds = containerIdMap.entries
        .map((entry) => (id: entry.key, counter: entry.value))
        .toList();
    sortedContainerIds.sort((a, b) => b.counter.compareTo(a.counter));

    int result = 1;
    for (int i = 0; i < 3; i++) {
      var container = sortedContainerIds[i];
      print('Container $i: $container');
      result = result * container.id;
    }

    return result;
  }

  @override
  int solvePart2() {
    int result = 1;
    for (int i = 0; i < 3; i++) {
      var idx = sortedContainerIds.length - 1 - i;
      var container = sortedContainerIds[idx];
      print('Container $i: $container');
      result = result * container.id;
    }
    return result;
  }
}
